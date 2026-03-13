#!/usr/bin/env bash
# check-version.sh
# Verifies that the VERSION file and library.properties declare the same version.
# Exits with code 1 if they differ.

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

VERSION_FILE="$REPO_ROOT/VERSION"
PROPS_FILE="$REPO_ROOT/library.properties"

if [[ ! -f "$VERSION_FILE" ]]; then
  echo "ERROR: VERSION file not found at $VERSION_FILE" >&2
  exit 1
fi

if [[ ! -f "$PROPS_FILE" ]]; then
  echo "ERROR: library.properties not found at $PROPS_FILE" >&2
  exit 1
fi

VERSION_FILE_VALUE=$(tr -d '[:space:]' < "$VERSION_FILE")
PROPS_VALUE=$(grep -E '^version=' "$PROPS_FILE" | cut -d'=' -f2 | tr -d '[:space:]')

echo "VERSION file    : $VERSION_FILE_VALUE"
echo "library.properties: $PROPS_VALUE"

if [[ "$VERSION_FILE_VALUE" != "$PROPS_VALUE" ]]; then
  echo ""
  echo "ERROR: Version mismatch detected!" >&2
  echo "  VERSION file       → $VERSION_FILE_VALUE" >&2
  echo "  library.properties → $PROPS_VALUE" >&2
  echo ""
  echo "Please sync both files before merging." >&2
  exit 1
fi

echo ""
echo "OK: Versions match ($VERSION_FILE_VALUE)"
