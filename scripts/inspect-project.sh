#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="${1:-.}"
echo "=== Hardware Integration: Project Inspection ==="
echo "Root: $(cd "$ROOT_DIR" && pwd)"
echo ""

echo "--- Project & Build Files ---"
find "$ROOT_DIR" -maxdepth 4 \( -name "*.sln" -o -name "*.csproj" -o -name "package.json" -o -name "Cargo.toml" -o -name "pyproject.toml" -o -name "CMakeLists.txt" -o -name "docker-compose*.yml" \) -not -path "*/.*" -not -path "*/node_modules/*" -not -path "*/bin/*" -not -path "*/obj/*" 2>/dev/null || true
echo ""

echo "--- Configuration Files ---"
find "$ROOT_DIR" -maxdepth 4 \( -name "appsettings*.json" -o -name "*.env*" -o -name "*.yaml" -o -name "*.yml" -o -name "*.toml" \) -not -path "*/.*" -not -path "*/node_modules/*" -not -path "*/bin/*" -not -path "*/obj/*" 2>/dev/null || true
echo ""

echo "--- Existing Hardware / Transport Keywords ---"
grep -rnE "(SerialPort|TcpClient|UdpClient|Socket|DllImport|LibraryImport|ctypes|cffi|Modbus|OSDP|HID|USB)" "$ROOT_DIR" \
  --exclude-dir={.git,node_modules,bin,obj,dist,build,.venv,venv} 2>/dev/null | head -n 40 || echo "No obvious hardware transport keywords found."
