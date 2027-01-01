#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
POLICY_FILE="$ROOT_DIR/config/policy.json"

if ! command -v python3 >/dev/null 2>&1; then
  printf 'ERROR: python3 is required to validate policy.json.\n' >&2
  exit 1
fi

python3 - "$POLICY_FILE" <<'PY'
import json
import sys
from pathlib import Path

path = Path(sys.argv[1])
try:
    policy = json.loads(path.read_text(encoding="utf-8"))
except (OSError, json.JSONDecodeError) as exc:
    print(f"ERROR: cannot read valid JSON from {path}: {exc}", file=sys.stderr)
    raise SystemExit(1)

errors = []
if policy.get("schema_version") != 1:
    errors.append("schema_version must be 1")
if policy.get("default_action") not in {"allow", "block"}:
    errors.append("default_action must be 'allow' or 'block'")

logging = policy.get("logging")
if not isinstance(logging, dict):
    errors.append("logging must be an object")
else:
    if not isinstance(logging.get("query_logging"), bool):
        errors.append("logging.query_logging must be boolean")
    if logging.get("retention_days") != 0:
        errors.append("starter policy must keep retention_days at 0")

categories = policy.get("categories")
if not isinstance(categories, dict) or not categories:
    errors.append("categories must be a non-empty object")
else:
    for name, settings in categories.items():
        if not isinstance(settings, dict):
            errors.append(f"categories.{name} must be an object")
            continue
        if not isinstance(settings.get("enabled"), bool):
            errors.append(f"categories.{name}.enabled must be boolean")
        if not isinstance(settings.get("sources"), list):
            errors.append(f"categories.{name}.sources must be a list")

for key in ("allowlist", "blocklist"):
    entries = policy.get(key)
    if not isinstance(entries, list):
        errors.append(f"{key} must be a list")
    elif any(not isinstance(item, str) or not item.strip() for item in entries):
        errors.append(f"{key} entries must be non-empty strings")

if errors:
    for error in errors:
        print(f"ERROR: {error}", file=sys.stderr)
    raise SystemExit(1)

print(f"OK: {path.relative_to(Path.cwd()) if path.is_relative_to(Path.cwd()) else path.name}")
PY

for script in "$ROOT_DIR"/scripts/*.sh; do
  [[ -f "$script" ]] || continue
  bash -n "$script"
  printf 'OK: shell syntax — %s\n' "${script#"$ROOT_DIR"/}"
done

printf 'All project validations passed. No system settings were changed.\n'
