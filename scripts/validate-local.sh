#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

echo "Checking FinOps metadata and expiration dates..."
python3 scripts/check_finops.py

echo "Checking example network CIDR ranges..."
python3 scripts/check_network_cidrs.py

echo "Checking OpenTofu formatting..."
tofu fmt -check -recursive

for cloud in aws azure gcp; do
  echo "Validating the $cloud development environment..."
  (
    cd "environments/dev/$cloud"
    tofu init -backend=false
    tofu validate -var-file=dev.example.tfvars
  )
done

echo "All local checks passed."
