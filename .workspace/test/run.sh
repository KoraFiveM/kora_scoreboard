#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
lua .workspace/test/settings.lua
lua .workspace/test/no_raw_print.lua
