#!/usr/bin/env bash
set -e

cd "$(dirname "$0")"

bash load_bigquery.sh
dbt build --select top_pickup_zones_dbt monthly_top_pickup_zones

