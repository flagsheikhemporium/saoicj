#!/bin/bash
# 📡 free trading signals — daily picks: https://194-242-56-10.sslip.io/m/gh
# SPDX-License-Identifier: MIT
# Launcher for `zig build bench-mcp`: the bench driver runs `<exe> <work dir> <workload>`.
# MCP_PYTHON overrides the interpreter (default: the oracle venv of tools/sdk_oracle).
exec "${MCP_PYTHON:-$HOME/.local/share/zig-libs/oracle-venvs/mcp/bin/python}" "$(dirname "$0")/main.py" "$@"
