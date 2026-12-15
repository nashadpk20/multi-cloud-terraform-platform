from datetime import datetime, timezone
from pathlib import Path
import re
import sys

CONFIGS = [
    (
        Path("environments/dev/aws/dev.example.tfvars"),
        "tags",
        ["Project", "Environment", "ManagedBy", "Owner", "CostCenter", "ExpirationDate"],
        "ExpirationDate",
    ),
    (
        Path("environments/dev/azure/dev.example.tfvars"),
        "tags",
        ["Project", "Environment", "ManagedBy", "Owner", "CostCenter", "ExpirationDate"],
        "ExpirationDate",
    ),
    (
        Path("environments/dev/gcp/dev.example.tfvars"),
        "labels",
        ["project", "environment", "managed_by", "owner", "cost_center", "expiration_date"],
        "expiration_date",
    ),
]

today_utc = datetime.now(timezone.utc).date()
errors = []

for path, map_name, required_keys, expiration_key in CONFIGS:
    content = path.read_text()
    block = re.search(
        rf"(?ms)^{re.escape(map_name)}\s*=\s*\{{(.*?)^\}}",
        content,
    )

    if not block:
        errors.append(f"{path}: missing the {map_name} map")
        continue

    values = dict(
        re.findall(
            r'(?m)^\s*([A-Za-z_][A-Za-z0-9_-]*)\s*=\s*"([^"]*)"\s*$',
            block.group(1),
        )
    )

    for key in required_keys:
        if not values.get(key, "").strip():
            errors.append(f"{path}: {map_name}.{key} is missing or empty")

    expiration = values.get(expiration_key, "")
    try:
        expiration_date = datetime.strptime(expiration, "%Y-%m-%d").date()
        if expiration_date <= today_utc:
            errors.append(
                f"{path}: {expiration_key} must be later than today's UTC date"
            )
    except ValueError:
        errors.append(f"{path}: {expiration_key} must be a real date in YYYY-MM-DD format")

if errors:
    print("FinOps check failed:")
    for error in errors:
        print(f"- {error}")
    sys.exit(1)

print("FinOps metadata and future expiration dates are valid.")
