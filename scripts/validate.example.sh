#!/usr/bin/env bash
set -euo pipefail

# Example only. This script performs repository-level checks that do not
# require database credentials.

required_paths=(
  "db"
  "apex"
  "deploy/manifests"
  "config/env"
  "docs"
)

echo "+------------------------------------+"
echo "| Example: template structure check  |"
echo "+------------------------------------+"
echo
echo "Template validation example"

for path in "${required_paths[@]}"; do
  if [[ ! -e "${path}" ]]; then
    echo "Missing required path: ${path}" >&2
    exit 1
  fi
  echo "Found: ${path}"
done

echo
echo "No database checks were executed."
echo "Add project-specific SQLcl, SQLcl Projects or Liquibase validation when ready."
