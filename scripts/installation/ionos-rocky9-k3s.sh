#!/usr/bin/env bash
set -euo pipefail

readonly vdc_id="${LAB_VDC_ID:-}"
readonly location='de/txl'
readonly template_id='e8a56b84-b717-42d9-85f6-123d12ed212e'
readonly image_id='76e1b922-aaab-11f1-b3fc-42ecf43f7eca'
readonly server_name='sametime-lab-01'
readonly lan_name='sametime-lab-public'
readonly ip_name='sametime-lab-ipv4'
readonly existing_lan_id="${LAB_EXISTING_LAN_ID:-}"
readonly ipv4_mode="${LAB_IPV4_MODE:-reserved}"

usage() {
  printf '%s\n' \
    'Usage:' \
    '  bash ionos-rocky9-k3s.sh plan [--with-https]' \
    '  LAB_VDC_ID=... bash ionos-rocky9-k3s.sh provision ADMIN_IPV4 PUBLIC_KEY.pub --apply [--with-https]' \
    '  bash ionos-rocky9-k3s.sh login LAB_HOST PRIVATE_KEY' \
    '  bash ionos-rocky9-k3s.sh install-k3s LAB_HOST PRIVATE_KEY K3S_VERSION' \
    '  bash ionos-rocky9-k3s.sh install-helm LAB_HOST PRIVATE_KEY' \
    '  bash ionos-rocky9-k3s.sh prepare-sametime-cluster LAB_HOST PRIVATE_KEY LAB_FQDN' \
    'LAB_HOST is a lab IPv4 address or fully qualified DNS name.'
}

die() { printf 'Error: %s\n' "$*" >&2; exit 1; }

valid_ipv4() {
  local octet
  local -a octets
  [[ $1 =~ ^([0-9]{1,3}\.){3}[0-9]{1,3}$ ]] || return 1
  IFS=. read -r -a octets <<< "$1"
  for octet in "${octets[@]}"; do
    (( 10#$octet <= 255 )) || return 1
  done
  [[ $1 != 0.0.0.0 && $1 != 255.255.255.255 ]]
}

valid_fqdn() {
  local host=$1
  # Require DNS labels and a final label containing a letter to reject malformed IPs.
  (( ${#host} <= 253 )) &&
    [[ $host =~ ^([A-Za-z0-9]([A-Za-z0-9-]{0,61}[A-Za-z0-9])?\.)+[A-Za-z0-9]([A-Za-z0-9-]{0,61}[A-Za-z0-9])?$ &&
       ${host##*.} =~ [A-Za-z] ]]
}

plan() {
  local network="new dedicated public LAN $lan_name"
  local address="one reserved IPv4 ($ip_name)"
  local ports='22'
  [[ -z $existing_lan_id ]] || network="reuse dedicated public LAN $lan_name (ID $existing_lan_id)"
  [[ $ipv4_mode != dhcp ]] || address='one dynamic public IPv4 via DHCP'
  [[ ${1:-} != --with-https ]] || ports='22 and 443'
  printf '%s\n' \
    "Target: IONOS / $location (${vdc_id:-set LAB_VDC_ID before provisioning})" \
    "Server: $server_name, Memory Cube M (4 vCPU, 16 GiB RAM, 240 GB), Rocky Linux 9" \
    "Network: $network, $address" \
    "Ingress: per-NIC firewall, TCP $ports from one explicit admin IPv4"
}

require_flag() {
  local flag=$1 help_text
  shift
  help_text=$(ionosctl "$@" --help)
  [[ $help_text == *"$flag"* ]] || die "ionosctl $* requires $flag. Check your CLI version."
}

provision() {
  local admin_ip=$1 public_key=$2 https_flag=${3:-} inventory lan_id ip_result public_ip server_id nic_id
  local -a nic_ip_args
  nic_ip_args=(--dhcp=true)
  [[ $vdc_id =~ ^[0-9a-fA-F]{8}(-[0-9a-fA-F]{4}){3}-[0-9a-fA-F]{12}$ ]] ||
    die 'Set LAB_VDC_ID to the intended IONOS VDC UUID.'
  [[ $ipv4_mode == reserved || $ipv4_mode == dhcp ]] || die 'LAB_IPV4_MODE must be reserved or dhcp.'
  [[ -z $existing_lan_id || $existing_lan_id =~ ^[0-9]+$ ]] || die 'Invalid LAB_EXISTING_LAN_ID.'
  valid_ipv4 "$admin_ip" || die 'Provide one SSH source IPv4 address, without a CIDR suffix.'
  [[ $public_key == *.pub && -f $public_key && $public_key != *,* ]] ||
    die 'Provide the path to one existing .pub file.'
  ssh-keygen -l -f "$public_key" >/dev/null || die 'Invalid SSH public key.'
  command -v ionosctl >/dev/null || die 'ionosctl is required.'

  require_flag --promote-volume server create
  require_flag --firewall-active nic create
  require_flag --firewall-type nic create
  require_flag --source-ip firewallrule create
  inventory=$(ionosctl datacenter list --cols DatacenterId,Location --no-headers)
  awk -v id="$vdc_id" -v loc="$location" 'tolower($1) == tolower(id) && $2 == loc { found=1 } END { exit !found }' \
    <<< "$inventory" || die "Configured VDC not found in $location. Check LAB_VDC_ID."
  inventory=$(ionosctl server list --datacenter-id "$vdc_id" --filters "name=$server_name" --cols ServerId,Name --no-headers)
  [[ $inventory != *"$server_name"* ]] || die "Server $server_name already exists. Review the existing setup."
  if [[ -n $existing_lan_id ]]; then
    inventory=$(ionosctl lan get --datacenter-id "$vdc_id" --lan-id "$existing_lan_id" \
      --cols LanId,Name,Public,State --no-headers)
    awk -v id="$existing_lan_id" -v name="$lan_name" \
      '$1 == id && $2 == name && $3 == "true" && $4 == "AVAILABLE" { found=1 } END { exit !found }' \
      <<< "$inventory" || die 'Expected an available public sametime-lab-public LAN with that ID.'
  else
    inventory=$(ionosctl lan list --datacenter-id "$vdc_id" --filters "name=$lan_name" --cols LanId,Name --no-headers)
    [[ $inventory != *"$lan_name"* ]] || die "LAN $lan_name already exists. Verify it and set LAB_EXISTING_LAN_ID."
  fi
  inventory=$(ionosctl ipblock list --filters "name=$ip_name,location=$location" --cols IpBlockId,Name --no-headers)
  [[ $inventory != *"$ip_name"* ]] || die "IP block $ip_name already exists. Review the existing setup."

  plan "$https_flag"
  printf 'Allowed source IPv4: %s\n' "$admin_ip"
  trap 'printf "%s\n" "Provisioning failed. Inspect the named resources in IONOS before retrying. Partial resources can incur charges." >&2' ERR
  lan_id=$existing_lan_id
  if [[ -z $lan_id ]]; then
    lan_id=$(ionosctl lan create --datacenter-id "$vdc_id" --name "$lan_name" --public=true \
      -w --cols LanId --no-headers | awk 'NF { print $1 }')
  fi
  [[ $lan_id =~ ^[0-9]+$ ]] || die "Could not read the new LAN ID. Inspect $lan_name."
  printf 'LAN ID: %s\n' "$lan_id"

  if [[ $ipv4_mode == reserved ]]; then
    ip_result=$(ionosctl ipblock create --location "$location" --name "$ip_name" --size 1 \
      -w --cols Ips --no-headers)
    public_ip=$(awk 'NF { gsub(/[][]/, "", $1); print $1 }' <<< "$ip_result")
    valid_ipv4 "$public_ip" || die "Could not read the reserved IPv4. Inspect $ip_name."
    printf 'Reserved IPv4: %s\n' "$public_ip"
    nic_ip_args+=(--ips "$public_ip")
  fi

  server_id=$(ionosctl server create --datacenter-id "$vdc_id" --name "$server_name" \
    --type CUBE --template-id "$template_id" --image-id "$image_id" \
    --ssh-key-paths "$public_key" --promote-volume -w --cols ServerId --no-headers | awk 'NF { print $1 }')
  [[ $server_id =~ ^[0-9a-fA-F-]{36}$ ]] || die "Could not read the server ID. Inspect $server_name."
  printf 'Server ID: %s\n' "$server_id"

  nic_id=$(ionosctl nic create --datacenter-id "$vdc_id" --server-id "$server_id" --name sametime-public \
    --lan-id "$lan_id" "${nic_ip_args[@]}" \
    --firewall-active=true --firewall-type INGRESS -w --cols NicId --no-headers | awk 'NF { print $1 }')
  [[ $nic_id =~ ^[0-9a-fA-F-]{36}$ ]] || die 'Could not read the NIC ID. Inspect the lab VM in IONOS.'
  ionosctl firewallrule create --datacenter-id "$vdc_id" --server-id "$server_id" --nic-id "$nic_id" \
    --name sametime-admin-ssh --direction INGRESS --protocol TCP --source-ip "$admin_ip" \
    --port-range-start 22 --port-range-end 22 -w
  if [[ $https_flag == --with-https ]]; then
    ionosctl firewallrule create --datacenter-id "$vdc_id" --server-id "$server_id" --nic-id "$nic_id" \
      --name sametime-https-admin --direction INGRESS --protocol TCP --source-ip "$admin_ip" \
      --port-range-start 443 --port-range-end 443 -w
  fi
  if [[ $ipv4_mode == dhcp ]]; then
    ip_result=$(ionosctl nic list --datacenter-id "$vdc_id" --server-id "$server_id" \
      --cols NicId,Ips --no-headers)
    public_ip=$(awk -v id="$nic_id" '$1 == id { gsub(/[][]/, "", $2); print $2 }' <<< "$ip_result")
    valid_ipv4 "$public_ip" || die 'VM and firewall created. Read the assigned IPv4 from the IONOS NIC details.'
  fi
  trap - ERR
  printf 'Provisioned %s at %s. Verify the SSH host key in the IONOS console before trusting it.\n' \
    "$server_name" "$public_ip"
}

ssh_options() {
  valid_ipv4 "$1" || valid_fqdn "$1" || die 'Provide a lab IPv4 address or fully qualified DNS name.'
  [[ -f $2 && $2 != *.pub ]] || die 'Provide the local private-key path for SSH.'
  ssh_args=(-i "$2" -o IdentitiesOnly=yes -o PasswordAuthentication=no
    -o KbdInteractiveAuthentication=no -o ConnectTimeout=10)
}

prepare_sametime_cluster() {
  local ssh_host=$1 private_key=$2 fqdn=$3 repo_root
  ssh_options "$ssh_host" "$private_key"
  valid_fqdn "$fqdn" || die 'Provide the lab FQDN.'
  repo_root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd -P)
  scp "${ssh_args[@]}" -o StrictHostKeyChecking=yes \
    "$repo_root/scripts/installation/setup-sametime.sh" \
    "$repo_root/scripts/installation/sametime-policy-selinux-renderer.sh" \
    "$repo_root/config/kubernetes/sametime-files-pvc.yaml" "root@$ssh_host:/root/"
  ssh "${ssh_args[@]}" -o StrictHostKeyChecking=yes "root@$ssh_host" \
    bash /root/setup-sametime.sh prepare-cluster "$fqdn" /root/sametime-files-pvc.yaml
}

setup_prerequisites() {
  local ssh_host=$1 private_key=$2 version=${3:-} prerequisites
  local -a command_args
  ssh_options "$ssh_host" "$private_key"
  [[ -z $version || $version =~ ^v[0-9]+\.[0-9]+\.[0-9]+\+k3s[0-9]+$ ]] ||
    die 'Provide an exact K3s release tag.'
  prerequisites="$(dirname -- "${BASH_SOURCE[0]}")/rocky9-k3s-prerequisites.sh"
  [[ -r $prerequisites ]] || die 'The Rocky Linux prerequisites script is missing.'
  command_args=(install-helm)
  if [[ -n $version ]]; then command_args=(install "$version"); fi
  ssh "${ssh_args[@]}" -o StrictHostKeyChecking=yes "root@$ssh_host" \
    bash -s -- "${command_args[@]}" < "$prerequisites"
}

case ${1:-} in
  plan)
    [[ $# == 1 || ( $# == 2 && $2 == --with-https ) ]] || die 'Usage: plan [--with-https]'
    plan "${2:-}"
    ;;
  provision)
    [[ ( $# == 4 || ( $# == 5 && $5 == --with-https ) ) && $4 == --apply ]] ||
      die 'Usage: provision ADMIN_IPV4 PUBLIC_KEY.pub --apply [--with-https]'
    provision "$2" "$3" "${5:-}"
    ;;
  login)
    [[ $# == 3 ]] || die 'Usage: login LAB_HOST PRIVATE_KEY'
    ssh_options "$2" "$3"
    exec ssh "${ssh_args[@]}" -o StrictHostKeyChecking=ask "root@$2"
    ;;
  install-k3s)
    [[ $# == 4 && -n $4 ]] || die 'Usage: install-k3s LAB_HOST PRIVATE_KEY K3S_VERSION'
    setup_prerequisites "$2" "$3" "$4"
    ;;
  install-helm)
    [[ $# == 3 ]] || die 'Usage: install-helm LAB_HOST PRIVATE_KEY'
    setup_prerequisites "$2" "$3"
    ;;
  prepare-sametime-cluster)
    [[ $# == 4 ]] || die 'Usage: prepare-sametime-cluster LAB_HOST PRIVATE_KEY LAB_FQDN'
    prepare_sametime_cluster "$2" "$3" "$4"
    ;;
  -h|--help|'') usage ;;
  *) usage >&2; exit 2 ;;
esac
