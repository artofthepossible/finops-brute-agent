#!/bin/bash
# Daryl's session-start hook.
# He checks the files before every shift. You should too.
set -euo pipefail

# Only run in remote (Claude Code on the web) environments
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

PROJECT_DIR="${CLAUDE_PROJECT_DIR:-$(git -C "$(dirname "$0")" rev-parse --show-toplevel 2>/dev/null || pwd)}"

echo "Daryl is checking in. Reviewing the files..."

# Validate Python is available (used for YAML/JSON linting)
if ! command -v python3 &>/dev/null; then
  echo "python3 not found - Daryl is disappointed but not surprised." >&2
  exit 1
fi

# Install yamllint for proper YAML linting if not present
if ! python3 -c "import yamllint" 2>/dev/null; then
  echo "Installing yamllint..."
  pip3 install --quiet yamllint
fi

echo "Validating YAML syntax..."
python3 -m yamllint -c "$PROJECT_DIR/.yamllint.yaml" "$PROJECT_DIR/daryl.yaml"

echo "Validating JSON syntax..."
python3 -m json.tool "$PROJECT_DIR/sample-spend-report.json" > /dev/null

echo "Environment ready. Daryl has reviewed the manifest. Proceed."
