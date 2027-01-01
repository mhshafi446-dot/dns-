#!/usr/bin/env bash
set -euo pipefail

if ! command -v ip >/dev/null 2>&1; then
  printf 'ERROR: the ip command is required (usually provided by iproute2).\n' >&2
  exit 1
fi

printf '%s\n' 'Read-only network snapshot for this computer'
printf '%s\n' 'This script does not connect to or modify the router.'
printf '\n%s\n' 'IPv4 default route:'
ip -4 route show default || true

printf '\n%s\n' 'IPv6 default route:'
ip -6 route show default || true

printf '\n%s\n' 'Network interfaces:'
ip -brief link show || true

printf '\n%s\n' 'Review and redact local addresses or interface identifiers before sharing output.\n'
