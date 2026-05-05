#!/usr/bin/env bash
set -euo pipefail

# Example only. Adapt this script before using it in a real project.
# It prints the intended SQLcl export command and does not require a real connection.

: "${DB_CONN_ALIAS:=DEV_CONN_ALIAS}"
: "${APEX_APP_ID:=APEX_APP_ID}"
: "${APEX_EXPORT_DIR:=apex/core/f100}"

echo "+--------------------------------------+"
echo "| Example: APEX source/export command  |"
echo "+--------------------------------------+"
echo
echo "APEX export example"
echo "Connection alias: ${DB_CONN_ALIAS}"
echo "Application ID: ${APEX_APP_ID}"
echo "Export directory: ${APEX_EXPORT_DIR}"
echo
echo "Review and adapt the command below for your SQLcl and APEX versions:"
echo "sql ${DB_CONN_ALIAS}"
echo "apex export -applicationid ${APEX_APP_ID} -split -dir ${APEX_EXPORT_DIR}"
