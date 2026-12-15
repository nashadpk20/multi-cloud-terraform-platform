from ipaddress import IPv4Network, ip_network
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[1]


def read_file(path):
    return path.read_text()


def read_string_variable(text, name):
    match = re.search(
        rf'(?m)^\s*{re.escape(name)}\s*=\s*"([^"]+)"',
        text,
    )
    if not match:
        raise ValueError(f"Could not find {name}.")
    return match.group(1)


def read_map_body(text, name):
    match = re.search(
        rf"(?m)^\s*{re.escape(name)}\s*=\s*\{{",
        text,
    )
    if not match:
        raise ValueError(f"Could not find the {name} map.")

    opening = text.find("{", match.start())
    depth = 0
    for index in range(opening, len(text)):
        if text[index] == "{":
            depth += 1
        elif text[index] == "}":
            depth -= 1
            if depth == 0:
                return text[opening + 1:index]

    raise ValueError(f"The {name} map is missing its closing brace.")


def read_object_subnet_cidrs(text):
    return re.findall(r'\bcidr_block\s*=\s*"([^"]+)"', text)


def read_string_map_cidrs(text, name):
    body = read_map_body(text, name)
    return re.findall(r'(?m)^\s*[\w-]+\s*=\s*"([^"]+)"', body)


def validate_environment(name, subnet_values, parent_value=None):
    if len(subnet_values) < 2:
        raise ValueError("Define at least two subnets.")

    subnets = [ip_network(value, strict=True) for value in subnet_values]
    if any(not isinstance(subnet, IPv4Network) for subnet in subnets):
        raise ValueError("Only IPv4 subnet ranges are expected.")

    parent = ip_network(parent_value, strict=True) if parent_value else None
    if parent and not isinstance(parent, IPv4Network):
        raise ValueError("The parent range must be IPv4.")

    if parent:
        outside = [str(subnet) for subnet in subnets if not subnet.subnet_of(parent)]
        if outside:
            raise ValueError(
                f"Subnet range(s) outside the parent network {parent}: "
                + ", ".join(outside)
            )

    for index, subnet in enumerate(subnets):
        for other in subnets[index + 1:]:
            if subnet.overlaps(other):
                raise ValueError(f"Subnet ranges overlap: {subnet} and {other}.")

    parent_note = f" inside {parent}" if parent else ""
    print(f"{name}: {len(subnets)} subnet ranges are valid and non-overlapping{parent_note}.")


try:
    aws = read_file(ROOT / "environments/dev/aws/dev.example.tfvars")
    azure = read_file(ROOT / "environments/dev/azure/dev.example.tfvars")
    gcp = read_file(ROOT / "environments/dev/gcp/dev.example.tfvars")

    validate_environment(
        "AWS",
        read_object_subnet_cidrs(aws),
        read_string_variable(aws, "vpc_cidr"),
    )
    validate_environment(
        "Azure",
        read_object_subnet_cidrs(azure),
        read_string_variable(azure, "vnet_cidr"),
    )
    validate_environment(
        "GCP",
        read_string_map_cidrs(gcp, "subnets"),
    )
except (OSError, ValueError) as error:
    print(f"Network CIDR check failed: {error}", file=sys.stderr)
    raise SystemExit(1)
