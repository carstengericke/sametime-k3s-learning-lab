#!/usr/bin/env bash
set -euo pipefail
umask 077

level=${SAMETIME_POLICY_SELINUX_LEVEL:-}
if ! [[ $level =~ ^s0:c(0|[1-9][0-9]{0,3}),c(0|[1-9][0-9]{0,3})$ ]]; then
  printf '%s\n' 'Set SAMETIME_POLICY_SELINUX_LEVEL to a dedicated pair, e.g. s0:c123,c456.' >&2
  exit 1
fi
first=${BASH_REMATCH[1]}
second=${BASH_REMATCH[2]}
if (( first >= second || second > 1023 )); then
  printf '%s\n' 'Choose two distinct SELinux categories in ascending order, between 0 and 1023.' >&2
  exit 1
fi

stage=$(mktemp -d)
trap 'find "$stage" -maxdepth 1 -type f -delete; rmdir -- "$stage"' EXIT

# Preserve unrelated chart documents, including Secret manifests, byte for
# byte within each YAML document. Only parse the two deployments we own here.
awk -v dir="$stage" '
function flush( path, file) {
  if (body == "") return
  if (kind == "Deployment" && (name == "admin" || name == "community")) {
    if (++seen[name] != 1 || !policy_claim) { invalid=1; exit 1 }
    file=name ".yaml"
  } else {
    file="other-" (++n) ".yaml"
  }
  path=dir "/" file
  printf "%s", body > path
  close(path)
  print file
  body=kind=name=""
  metadata=policy_claim=0
}
/^---[[:space:]]*$/ { flush(); next }
{
  body=body $0 "\n"
  if (/^kind: /) kind=$2
  if (/^[^[:space:]]/) metadata=0
  if (/^metadata:[[:space:]]*$/) metadata=1
  if (metadata && /^  name: /) name=$2
  if (/^[[:space:]]+claimName: sametime-policy-pvc[[:space:]]*$/) policy_claim=1
}
END {
  if (invalid) exit 1
  flush()
  if (seen["admin"] != 1 || seen["community"] != 1) exit 1
}' > "$stage/order" || {
  printf '%s\n' 'Expected exactly one admin and one community Deployment using sametime-policy-pvc.' >&2
  exit 1
}

for deployment in admin community; do
  printf '%s\n' \
    'apiVersion: kustomize.config.k8s.io/v1beta1' \
    'kind: Kustomization' \
    "resources: [$deployment.yaml]" \
    'patches:' \
    '- path: patch.yaml' > "$stage/kustomization.yaml"
  printf '%s\n' \
    'apiVersion: apps/v1' \
    'kind: Deployment' \
    'metadata:' \
    "  name: $deployment" \
    'spec:' \
    '  template:' \
    '    spec:' \
    '      securityContext:' \
    '        seLinuxOptions:' \
    "          level: \"$level\"" > "$stage/patch.yaml"
  k3s kubectl kustomize "$stage" > "$stage/$deployment.rendered.yaml"
done

while IFS= read -r file; do
  case $file in
    admin.yaml) file=admin.rendered.yaml ;;
    community.yaml) file=community.rendered.yaml ;;
  esac
  printf '%s\n' '---'
  cat "$stage/$file"
done < "$stage/order"
