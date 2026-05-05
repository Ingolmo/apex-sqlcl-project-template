#!/usr/bin/env bash
set -euo pipefail

# Example only. This script describes an order and prints candidate paths.
# It does not execute SQL files or connect to a database.

: "${DB_CONN_ALIAS:=DEV_CONN_ALIAS}"
: "${DEPLOY_ENVIRONMENT:=dev}"

echo "+------------------------------------+"
echo "| Example: database deployment order |"
echo "+------------------------------------+"
echo
echo "Database deployment example"
echo "Environment: ${DEPLOY_ENVIRONMENT}"
echo "Connection alias: ${DB_CONN_ALIAS}"
echo
echo "Suggested order:"
echo "1. db/data/core"
echo "2. db/data/seed"
echo "3. db/app/core"
echo "4. db/app/seed"
echo "5. db/api/core"
echo "6. db/cross_schema/core"
echo "7. db/*/post_deploy and deploy/post_deploy where applicable"
echo
echo "Adapt this script to SQLcl scripts, SQLcl Projects or Liquibase before real use."
