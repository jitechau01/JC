#!/usr/bin/env bash
# Usage: bash scripts/deploy_snowflake.sh DEV
set -e
ENV=${1:-DEV}
# One-time setup before the first deploy (change history lives outside the project database):
#   create database if not exists METADATA;
schemachange deploy \
  --root-folder snowflake \
  --vars "{\"env\": \"$ENV\"}" \
  --change-history-table METADATA.SCHEMACHANGE.CHANGE_HISTORY_$ENV \
  --create-change-history-table
