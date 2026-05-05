#!/usr/bin/env bash
set -euo pipefail

# Example only. Adapt this script before using it in a real project.
# It prints the intended SQLcl import inputs and does not connect to a database.

: "${DB_CONN_ALIAS:=DEV_CONN_ALIAS}"
: "${APEX_WORKSPACE:=MY_WORKSPACE}"
: "${APEX_APP_ID:=APEX_APP_ID}"
: "${APEX_EXPORT_DIR:=apex/core/f100}"

echo "+------------------------------------+"
echo "| Example: APEX import preparation   |"
echo "+------------------------------------+"
echo
echo "APEX import example"
echo "Connection alias: ${DB_CONN_ALIAS}"
echo "Workspace: ${APEX_WORKSPACE}"
echo "Application ID: ${APEX_APP_ID}"
echo "Export directory: ${APEX_EXPORT_DIR}"
echo
echo "Adapt the import command to your SQLcl and APEX versions before running it."
echo "Typical imports should happen after database objects and grants are deployed."
