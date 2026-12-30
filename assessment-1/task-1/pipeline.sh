#!/usr/bin/env bash
set -euo pipefail

# Conservative service inventory for the single, dedicated private lab subnet.
# This deliberately does not run Nmap vulnerability scripts or exploit checks.

readonly LAB_CIDR="192.168.56.0/24"
readonly SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
readonly OUTPUT_DIR="${1:-${SCRIPT_DIR}/output}"

if [[ $# -gt 1 ]]; then
  echo "Usage: $0 [output-directory]" >&2
  exit 2
fi

if [[ ! -x "$(command -v nmap || true)" ]]; then
  echo "Error: nmap is required; install it using your distribution's package manager." >&2
  exit 1
fi

mkdir -p "$OUTPUT_DIR"

echo "Authorized target range is fixed to ${LAB_CIDR}."
echo "Confirm this is your isolated host-only/internal lab subnet and that your signed RoE is active."
read -r -p "Type the exact CIDR to continue: " confirmation
if [[ "$confirmation" != "$LAB_CIDR" ]]; then
  echo "Confirmation did not match; no scan was run." >&2
  exit 1
fi

stamp="$(date -u +%Y%m%dT%H%M%SZ)"
echo "Starting low-rate service/version inventory for ${LAB_CIDR} at ${stamp}."
nmap -n -sV --version-light -T2 --max-retries 2 --host-timeout 5m \
  -oA "${OUTPUT_DIR}/inventory-${stamp}" "$LAB_CIDR"
echo "Inventory complete. Review findings manually and preserve the raw output."
