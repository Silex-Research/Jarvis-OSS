#!/bin/bash
set -euo pipefail

# refresh-costs.sh — Template for populating dashboard/state/costs.json
#
# Prerequisites:
#   1. Install gcloud CLI: https://cloud.google.com/sdk/docs/install
#   2. Authenticate: gcloud auth login
#   3. Update the BigQuery table names below to match your billing export
#
# Setup:
#   1. Enable billing export in GCP Console → Billing → Billing export
#   2. Note your dataset and table names
#   3. Replace the placeholder values below
#   4. Run: ./scripts/refresh-costs.sh

# ── CONFIGURE THESE ──
BILLING_PROJECT="YOUR_BILLING_PROJECT"
BILLING_TABLE="YOUR_DATASET.YOUR_TABLE"
# If you have multiple billing accounts, add more UNION ALL blocks

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
STATE_FILE="$SCRIPT_DIR/../dashboard/state/costs.json"

echo "Fetching billing data from BigQuery..."
echo ""
echo "NOTE: Update the BigQuery table references in this script first."
echo "See: https://cloud.google.com/billing/docs/how-to/export-data-bigquery"
echo ""

# Example query — customize for your project structure:
# bq query --project_id=$BILLING_PROJECT --use_legacy_sql=false --format=json \
# "SELECT project.id AS project, ROUND(SUM(cost), 2) AS cost
#  FROM \`$BILLING_TABLE\`
#  WHERE invoice.month = FORMAT_DATE('%Y%m', CURRENT_DATE())
#  GROUP BY 1 ORDER BY cost DESC"

echo "Template script — edit scripts/refresh-costs.sh with your BigQuery details."
