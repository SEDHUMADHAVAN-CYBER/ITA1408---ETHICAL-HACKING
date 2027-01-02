#!/usr/bin/env bash
set -euo pipefail

readonly DEFAULT_CIDR="192.168.56.0/24"
readonly SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
readonly OUTPUT_DIR="${1:-${SCRIPT_DIR}/appendices}"

if [[ $# -gt 1 ]]; then
  echo "Usage: $0 [output-directory]" >&2
  exit 2
fi

mkdir -p "$OUTPUT_DIR"

echo "This collector is restricted to a dedicated private lab subnet."
echo "Confirm the exact approved CIDR from the signed RoE."
read -r -p "Type the exact CIDR to continue: " lab_cidr

if [[ "$lab_cidr" != "$DEFAULT_CIDR" ]]; then
  echo "Refused: CIDR is not the fixed lab example ${DEFAULT_CIDR}. No scan ran." >&2
  exit 2
fi

stamp="$(date -u +%Y%m%dT%H%M%SZ)"
commands="${OUTPUT_DIR}/commands.txt"
{
  echo "UTC collection timestamp: ${stamp}"
  echo "Authorized CIDR: ${lab_cidr}"
  echo "Tool versions:"
  command -v nmap >/dev/null 2>&1 && nmap --version | head -n 2 || echo "nmap: unavailable"
  command -v traceroute >/dev/null 2>&1 && traceroute --version 2>&1 | head -n 2 || echo "traceroute: unavailable"
  command -v mtr >/dev/null 2>&1 && mtr --version 2>&1 | head -n 2 || echo "mtr: unavailable"
  command -v tshark >/dev/null 2>&1 && tshark --version 2>&1 | head -n 2 || echo "tshark: unavailable"
  command -v tcpdump >/dev/null 2>&1 && tcpdump --version 2>&1 | head -n 2 || echo "tcpdump: unavailable"
} > "$commands"

if [[ ! -x "$(command -v nmap || true)" ]]; then
  echo "nmap is required; no active collection was run." >&2
  exit 1
fi

hosts_file="${OUTPUT_DIR}/nmap-hosts.txt"
nmap -n -PR -sn -T3 -oG "${hosts_file}" "$lab_cidr" \
  | tee "${OUTPUT_DIR}/nmap-discovery.txt"
nmap -n -PR -sT -sV --version-light --traceroute -O -T3 \
  --host-timeout 5m -oA "${OUTPUT_DIR}/nmap-os-traceroute" "$lab_cidr" \
  | tee "${OUTPUT_DIR}/nmap-os-traceroute.txt"

for host in $(awk '/^Host: / {print $2}' "${hosts_file}" | sort -u); do
  echo "==== traceroute $host ==== " | tee -a "${OUTPUT_DIR}/traceroute.txt"
  if command -v traceroute >/dev/null 2>&1; then
    traceroute -n -m 16 "$host" | tee -a "${OUTPUT_DIR}/traceroute.txt"
  else
    echo "traceroute: unavailable" | tee -a "${OUTPUT_DIR}/traceroute.txt"
  fi

  echo "==== mtr $host ==== " | tee -a "${OUTPUT_DIR}/mtr.txt"
  if command -v mtr >/dev/null 2>&1; then
    mtr -n -r -c 5 "$host" | tee -a "${OUTPUT_DIR}/mtr.txt"
  else
    echo "mtr: unavailable" | tee -a "${OUTPUT_DIR}/mtr.txt"
  fi
done

read -r -p "Passive capture duration in seconds (default 60): " capture_seconds
capture_seconds="${capture_seconds:-60}"
if [[ ! "$capture_seconds" =~ ^[0-9]+$ ]] || (( capture_seconds < 1 || capture_seconds > 300)); then
  echo "Capture duration must be an integer from 1 to 300; skipping passive capture." >&2
elif command -v tshark >/dev/null 2>&1; then
  tshark -a "duration:${capture_seconds}" -f "broadcast or multicast or arp" \
    -Y "arp || mdns || nbns || dhcp || llmnr" \
    -V > "${OUTPUT_DIR}/passive-tshark.txt"
elif command -v tcpdump >/dev/null 2>&1; then
  timeout "${capture_seconds}s" tcpdump -nn -e -s0 \
    'broadcast or multicast or arp' > "${OUTPUT_DIR}/passive-tcpdump.txt" 2>&1
else
  echo "Passive capture unavailable: tshark/tcpdump not installed." \
    > "${OUTPUT_DIR}/passive-unavailable.txt"
fi

echo "Collection complete. Preserve raw files and reconcile every map with VM ground truth."
