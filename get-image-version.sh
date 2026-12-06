#!/usr/bin/env bash
# Prints the version tag of the base image in a Dockerfile's FROM line.
# Example: FROM ghcr.io/paperless-ngx/paperless-ngx:3.5.1  ->  3.5.1
#
# Usage: ./get-image-version.sh [path/to/Dockerfile]   (default: ./Dockerfile)
set -euo pipefail

dockerfile="${1:-Dockerfile}"

if [[ ! -f "$dockerfile" ]]; then
  echo "Error: '$dockerfile' not found" >&2
  exit 1
fi

# Take the first FROM instruction (case-insensitive) and skip flags such as --platform=...
image=$(awk '{ sub(/\r$/, "") }
  toupper($1) == "FROM" {
    for (i = 2; i <= NF; i++) if ($i !~ /^--/) { print $i; exit }
  }' "$dockerfile")

if [[ -z "$image" ]]; then
  echo "Error: no FROM instruction found in '$dockerfile'" >&2
  exit 1
fi

image="${image%%@*}"   # drop a digest such as @sha256:...
name="${image##*/}"    # keep the last path part, so a registry port (host:5000/...) is not read as a tag

if [[ "$name" != *:* ]]; then
  echo "Error: image '$image' has no explicit tag" >&2
  exit 1
fi

echo "${name##*:}"
