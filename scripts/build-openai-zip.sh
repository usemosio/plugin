#!/usr/bin/env bash
# Build the ZIP uploaded at platform.openai.com/plugins (portable layout:
# plugin.json, mcp.json, skills/, assets/ at the archive root).
set -euo pipefail
cd "$(dirname "$0")/.."
version=$(python3 -c 'import json;print(json.load(open("plugin.json"))["version"])')
claude=$(python3 -c 'import json;print(json.load(open(".claude-plugin/plugin.json"))["version"])')
[ "$version" = "$claude" ] || { echo "version mismatch: plugin.json $version, .claude-plugin $claude" >&2; exit 1; }
out="dist/mosio-plugin-$version.zip"
mkdir -p dist
rm -f "$out"
zip -qr "$out" plugin.json mcp.json LICENSE README.md skills assets -x '*.DS_Store'
echo "$out"
