#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="${1:-.}"
echo "=== Hardware Integration: Validation Check ==="

echo "--- Git Status (Modified & Untracked Files) ---"
if git -C "$ROOT_DIR" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  git -C "$ROOT_DIR" status --short
else
  echo "Not a git repository."
fi
echo ""

echo "--- Checking for Hardcoded Endpoints / Ports ---"
grep -rnE "(/dev/tty|COM[0-9]+|[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3})" "$ROOT_DIR" \
  --exclude-dir={.git,node_modules,bin,obj,dist,build,.venv,venv} 2>/dev/null | head -n 30 || echo "No obvious hardcoded ports/IPs detected."
echo ""

echo "--- Validation Reminder ---"
echo "1. Ensure build and all unit/integration tests pass."
echo "2. Ensure templates/validation-report.md is completed."
echo "3. Clearly distinguish simulated tests from physical hardware verification."
echo "4. Run Phase 7 (Mode C) to archive integration artifacts into references/integrations/<device-slug>/."
