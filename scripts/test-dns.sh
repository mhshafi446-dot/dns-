#!/usr/bin/env bash
set -euo pipefail

usage() {
  printf 'Usage: %s <dns-server-ip> [domain]\n' "$0" >&2
  printf 'Example: %s 192.0.2.53 example.com\n' "$0" >&2
}

if [[ $# -lt 1 || $# -gt 2 ]]; then
  usage
  exit 2
fi

dns_server="$1"
domain="${2:-example.com}"

if [[ ! "$dns_server" =~ ^[0-9A-Fa-f:.]+$ ]]; then
  printf 'ERROR: provide a literal IPv4 or IPv6 address for the DNS server.\n' >&2
  exit 2
fi

if [[ ! "$domain" =~ ^[A-Za-z0-9.-]+$ ]]; then
  printf 'ERROR: domain contains unsupported characters.\n' >&2
  exit 2
fi

if ! command -v dig >/dev/null 2>&1; then
  printf 'ERROR: dig is required (usually provided by the dnsutils or bind-tools package).\n' >&2
  exit 1
fi

printf 'Querying %s for A %s ...\n' "$dns_server" "$domain"
result="$(dig +time=3 +tries=1 +noall +comments +answer "@$dns_server" "$domain" A)" || {
  printf 'ERROR: DNS query command failed.\n' >&2
  exit 1
}

printf '%s\n' "$result"

if [[ "$result" != *'status: NOERROR'* ]]; then
  printf 'ERROR: resolver did not return NOERROR.\n' >&2
  exit 1
fi

printf 'DNS resolver returned NOERROR. Review the answer above.\n'
