#!/usr/bin/env bash
set -euo pipefail
umask 077

usage() {
  printf '%s\n' \
    'Usage (on Rocky Linux 9 x86_64):' \
    '  sudo bash rocky9-k3s-prerequisites.sh install K3S_VERSION' \
    '  sudo bash rocky9-k3s-prerequisites.sh install-helm'
}

die() { printf 'Error: %s\n' "$*" >&2; exit 1; }

case ${1:-} in
  -h|--help|'') usage; exit 0 ;;
  install)
    [[ $# == 2 && $2 =~ ^v[0-9]+\.[0-9]+\.[0-9]+\+k3s[0-9]+$ ]] ||
      die 'Usage: install K3S_VERSION (an exact release tag).'
    version=$2
    ;;
  install-helm)
    [[ $# == 1 ]] || die 'Usage: install-helm'
    version=''
    ;;
  *) usage >&2; exit 2 ;;
esac
(( EUID == 0 )) || die 'Run as root on the Rocky Linux host.'

. /etc/os-release
[[ $ID == rocky && $VERSION_ID == 9* && $(uname -m) == x86_64 ]] ||
  { printf '%s\n' 'Expected Rocky Linux 9 on x86_64.' >&2; exit 1; }
install_k3s() (
  local installer
  if command -v cloud-init >/dev/null; then timeout 300 cloud-init status --wait; fi
  if command -v k3s >/dev/null || systemctl cat k3s.service >/dev/null 2>&1 ||
     [[ -e /etc/rancher/k3s/config.yaml ]]; then
    printf '%s\n' 'Existing K3s installation or configuration. Inspect it before retrying.' >&2
    exit 1
  fi
  dnf install -y curl container-selinux
  installer=$(mktemp)
  trap 'rm -f -- "$installer"' EXIT
  curl --fail --silent --show-error --location --proto '=https' \
    https://get.k3s.io --output "$installer"
  if systemctl is-active --quiet firewalld; then
    firewall-cmd --permanent --zone=trusted --add-source=10.42.0.0/16
    firewall-cmd --permanent --zone=trusted --add-source=10.43.0.0/16
    firewall-cmd --reload
  fi
  INSTALL_K3S_VERSION="$version" sh "$installer" server --selinux --write-kubeconfig-mode=0600
)

install_helm() (
  local archive='helm-v3.22.1-linux-amd64.tar.gz'
  local checksum='896cf63684a42a723d61c980369d6e588330927deb13676ca0d85006dd6da0ea'
  local existing temp_dir
  if command -v helm >/dev/null; then
    existing=$(helm version --template '{{.Version}}')
    if [[ $existing != v3.22.1 ]]; then
      printf 'Existing Helm %s differs from the lab version v3.22.1.\n' "$existing" >&2
      exit 1
    fi
  else
    temp_dir=$(mktemp -d)
    cd "$temp_dir"
    trap 'rm -f -- "$temp_dir/$archive" "$temp_dir/linux-amd64/helm"; rmdir -- "$temp_dir/linux-amd64" "$temp_dir" 2>/dev/null || true' EXIT
    curl --fail --silent --show-error --location --proto '=https' \
      "https://get.helm.sh/$archive" --output "$archive"
    printf '%s  %s\n' "$checksum" "$archive" | sha256sum --check
    tar -xzf "$archive" linux-amd64/helm
    install -m 0755 linux-amd64/helm /usr/local/bin/helm
  fi
  helm version
  helm --kubeconfig /etc/rancher/k3s/k3s.yaml list -A
)

if [[ -n $version ]]; then install_k3s; fi
systemctl is-active k3s

# systemd can report active before the Kubernetes objects exist.
wait_for_objects() {
  local deadline=$((SECONDS + 180)) names
  until names=$(k3s kubectl --request-timeout=5s get "$@" -o name 2>/dev/null) && [[ -n $names ]]; do
    if (( SECONDS >= deadline )); then
      printf 'Timed out waiting for Kubernetes resources: %s\n' "$*" >&2
      k3s kubectl --request-timeout=5s get "$@" >&2 || true
      return 1
    fi
    sleep 3
  done
}

wait_for_objects nodes
k3s kubectl wait --for=condition=Ready node --all --timeout=180s
wait_for_objects deployment/coredns -n kube-system
k3s kubectl -n kube-system rollout status deployment/coredns --timeout=180s
k3s kubectl get nodes -o wide
k3s kubectl get pods -A
install_helm
