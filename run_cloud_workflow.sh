#!/usr/bin/env bash
set -e

cd "$(dirname "$0")"

bash run_warehouse.sh
gcloud run jobs execute taxi-pipeline --region=us-central1 --wait
