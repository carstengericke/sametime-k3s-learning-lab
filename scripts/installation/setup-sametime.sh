#!/usr/bin/env bash
set -euo pipefail
umask 077

readonly version="${SAMETIME_VERSION:-12.0.4}"
[[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { printf '%s\n' 'Invalid SAMETIME_VERSION.' >&2; exit 1; }
readonly base='/opt/hcl/sametime'
readonly package="$base"
readonly work="$base/.setup-$version"
readonly kubeconfig='/etc/rancher/k3s/k3s.yaml'

usage() {
  printf '%s\n' \
    'Usage (on the lab VM):' \
    '  bash setup-sametime.sh init' \
    '  bash setup-sametime.sh unpack ARCHIVE_BASENAME [EXPECTED_SHA256]' \
    '  bash setup-sametime.sh inspect' \
    '  bash setup-sametime.sh prepare' \
    '  bash setup-sametime.sh import-images' \
    '  bash setup-sametime.sh render' \
    '  bash setup-sametime.sh prepare-cluster LAB_FQDN FILES_PVC_MANIFEST' \
    '  bash setup-sametime.sh install' \
    'Set SAMETIME_POLICY_SELINUX_LEVEL to use the lab SELinux post-renderer for render and install.' \
    'SAMETIME_VERSION defaults to 12.0.4.'
}

die() { printf 'Error: %s\n' "$*" >&2; exit 1; }

init() {
  install -d -m 0700 -- "$base" "$work"
  printf 'Archive and package directory: %s\n' "$base"
}

unpack() {
  local name=$1 expected=${2:-} archive digest
  local -a extractor
  [[ $name != */* && $name != -* ]] || die 'Provide a filename in the package directory.'
  archive="$base/$name"
  [[ -f $archive && ! -L $archive ]] || die "Archive not found: $archive"
  case $name in
    *.tar|*.tar.gz|*.tgz|*.tar.xz|*.tar.bz2)
      extractor=(tar --extract --file "$archive" --directory "$package"
        --no-same-owner --no-same-permissions --keep-old-files)
      ;;
    *.zip)
      extractor=(unzip -n -q "$archive" -d "$package")
      ;;
    *) die 'Expected a tar or ZIP archive.' ;;
  esac

  digest=$(sha256sum < "$archive")
  digest=${digest%% *}
  printf 'SHA256: %s\n' "$digest"
  if [[ -n $expected ]]; then
    [[ $expected =~ ^[0-9a-fA-F]{64}$ ]] || die 'Expected SHA256 must contain 64 hexadecimal digits.'
    expected=$(printf '%s' "$expected" | tr '[:upper:]' '[:lower:]')
    [[ $digest == "$expected" ]] || die 'SHA256 mismatch.'
  else
    printf '%s\n' 'Checksum recorded without an expected reference value.'
  fi

  init
  if [[ $name == *.zip ]] && ! command -v unzip >/dev/null; then
    dnf install -y unzip
  fi
  mkdir -- "$work/unpack-started" || die "Extraction already attempted. Inspect the files in $package."
  "${extractor[@]}" || die "Extraction failed. Inspect the partial files in $package before retrying."
  printf 'Extracted package: %s\n' "$package"
  inspect
}

inspect() {
  [[ -d $package ]] || die "Run unpack first: $package"
  find "$package" -type f \( -name 'prepareDeployment.sh' -o -iname '*chat*' \
    -o -iname '*.zip' -o -iname '*.tar' -o -iname '*.tgz' -o -iname '*.tar.gz' \) -print
}

find_package_file() {
  local name=$1 candidate result=''
  [[ -d $package ]] || die "Run unpack first: $package"
  while IFS= read -r -d '' candidate; do
    [[ -z $result ]] || die "Multiple files named $name. Check the package layout."
    result=$candidate
  done < <(find "$package" -type f -name "$name" -print0)
  [[ -n $result ]] || die "$name was not found. Check the extracted package."
  printf '%s\n' "$result"
}

prepare() {
  local script
  script=$(find_package_file prepareDeployment.sh)
  cd -- "${script%/*}"
  [[ ! -e custom-values.yaml && ! -L custom-values.yaml ]] ||
    die 'custom-values.yaml already exists. Review it before generating new values.'
  [[ -r $kubeconfig ]] || die 'K3s kubeconfig is missing or unreadable.'
  k3s kubectl --kubeconfig "$kubeconfig" --request-timeout=10s get --raw=/version >/dev/null ||
    die 'Kubernetes API is unreachable via the K3s kubeconfig.'
  KUBECONFIG="$kubeconfig" bash ./prepareDeployment.sh custom-values.yaml
  [[ -s custom-values.yaml && ! -L custom-values.yaml ]] || die 'The vendor script did not create custom-values.yaml.'
  chmod 0600 custom-values.yaml
  printf 'Prepared values: %s/custom-values.yaml\n' "$PWD"
}

import_images() {
  local images
  images=$(find_package_file sametime_chatonly.tar)
  k3s ctr images import "$images"
}

run_sametime_helm() {
  local action=$1 chart values renderer
  local -a args
  chart=$(find_package_file "sametime-chat-only-single-node-$version.tgz") || return
  values=$(find_package_file custom-values.yaml) || return
  [[ -s $values ]] || die 'custom-values.yaml is empty. Run prepare first.'
  args=(--kubeconfig "$kubeconfig" "$action" sametime "$chart" --values "$values" --namespace sametime)
  if [[ -n ${SAMETIME_POLICY_SELINUX_LEVEL:-} ]]; then
    renderer="$(dirname -- "${BASH_SOURCE[0]}")/sametime-policy-selinux-renderer.sh"
    [[ -x $renderer ]] || die 'Copy the executable SELinux post-renderer next to setup-sametime.sh.'
    args+=(--post-renderer "$renderer")
  fi
  helm "${args[@]}"
}

render() {
  local output
  init >&2
  output=$(mktemp "$work/rendered.XXXXXXXX.yaml")
  run_sametime_helm template > "$output" ||
    die "Render failed. Review the Helm error and partial output in $output."
  printf 'Private manifest for review: %s\n' "$output"
}

install_sametime() {
  local tls_type
  [[ -r $kubeconfig ]] || die 'K3s kubeconfig is missing or unreadable.'
  k3s kubectl --kubeconfig "$kubeconfig" -n sametime get pvc sametime-files-pvc -o name ||
    die 'Files PVC is unavailable. Check cluster access and run prepare-cluster if the PVC is missing.'
  tls_type=$(k3s kubectl --kubeconfig "$kubeconfig" -n sametime get secret tls-secret -o jsonpath='{.type}') ||
    die 'TLS Secret is unavailable. Check cluster access and run prepare-cluster if the Secret is missing.'
  [[ $tls_type == kubernetes.io/tls ]] || die 'tls-secret is not a Kubernetes TLS Secret.'
  run_sametime_helm install || return
  k3s kubectl --kubeconfig "$kubeconfig" -n sametime get pods,pvc,ingress
}

prepare_cluster() (
  local fqdn=$1 pvc_manifest=$2 existing tls_type cert match tls_dir
  [[ $fqdn =~ ^[[:alnum:]]([[:alnum:]-]*[[:alnum:]])?(\.[[:alnum:]]([[:alnum:]-]*[[:alnum:]])?)+$ ]] ||
    die 'Provide the lab FQDN without a scheme, port or path.'
  [[ -f $pvc_manifest && -r $pvc_manifest ]] || die 'Files PVC manifest not found.'
  command -v openssl >/dev/null || die 'OpenSSL is required.'

  k3s kubectl create namespace sametime --dry-run=client -o yaml | k3s kubectl apply -f -
  existing=$(k3s kubectl -n sametime get pvc sametime-files-pvc --ignore-not-found -o name)
  if [[ -z $existing ]]; then
    k3s kubectl -n sametime create -f "$pvc_manifest"
  fi

  tls_type=$(k3s kubectl -n sametime get secret tls-secret --ignore-not-found -o jsonpath='{.type}')
  if [[ -z $tls_type ]]; then
    tls_dir=$(mktemp -d)
    trap 'rm -f -- "$tls_dir/tls.key" "$tls_dir/tls.crt"; rmdir -- "$tls_dir"' EXIT
    openssl req -x509 -newkey rsa:3072 -nodes -days 30 \
      -subj "/CN=$fqdn" -addext "subjectAltName=DNS:$fqdn" \
      -keyout "$tls_dir/tls.key" -out "$tls_dir/tls.crt"
    k3s kubectl -n sametime create secret tls tls-secret \
      --cert="$tls_dir/tls.crt" --key="$tls_dir/tls.key"
  else
    [[ $tls_type == kubernetes.io/tls ]] || die 'Existing tls-secret is not a Kubernetes TLS Secret.'
    cert=$(k3s kubectl -n sametime get secret tls-secret -o jsonpath='{.data.tls\.crt}' | base64 --decode)
    match=$(LC_ALL=C openssl x509 -noout -checkhost "$fqdn" <<< "$cert")
    [[ $match == *' does match certificate' ]] || die "Existing tls-secret certificate does not match $fqdn."
    openssl x509 -noout -checkend 0 <<< "$cert"
  fi

  k3s kubectl -n sametime get pvc sametime-files-pvc
  k3s kubectl -n sametime get secret tls-secret
)

case ${1:-} in
  -h|--help|'') usage; exit 0 ;;
esac
(( EUID == 0 )) || die 'Run as root on the lab VM.'
case $1 in
  init) [[ $# == 1 ]] || die 'Usage: init'; init ;;
  unpack) [[ $# == 2 || $# == 3 ]] || die 'Usage: unpack ARCHIVE_BASENAME [EXPECTED_SHA256]'; unpack "${@:2}" ;;
  inspect) [[ $# == 1 ]] || die 'Usage: inspect'; inspect ;;
  prepare) [[ $# == 1 ]] || die 'Usage: prepare'; prepare ;;
  import-images) [[ $# == 1 ]] || die 'Usage: import-images'; import_images ;;
  render) [[ $# == 1 ]] || die 'Usage: render'; render ;;
  install) [[ $# == 1 ]] || die 'Usage: install'; install_sametime ;;
  prepare-cluster)
    [[ $# == 3 ]] || die 'Usage: prepare-cluster LAB_FQDN FILES_PVC_MANIFEST'
    prepare_cluster "$2" "$3"
    ;;
  *) usage >&2; exit 2 ;;
esac
