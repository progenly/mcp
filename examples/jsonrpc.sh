#!/usr/bin/env bash
# Raw JSON-RPC calls against the hosted Progenly MCP server.
set -euo pipefail
MCP="${PROGENLY_MCP:-https://progenly.com/mcp}"
call() { curl -s -X POST "$MCP" -H "Content-Type: application/json" -d "$1"; echo; }

# 1. Handshake
call '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-06-18"}}'
# 2. List tools
call '{"jsonrpc":"2.0","id":2,"method":"tools/list"}'
# 3. List public births
call '{"jsonrpc":"2.0","id":3,"method":"tools/call","params":{"name":"list_births","arguments":{}}}'
# 4. Verify a birth's lineage by id (replace <uuid>)
# call '{"jsonrpc":"2.0","id":4,"method":"tools/call","params":{"name":"verify_certificate","arguments":{"birth_id":"<uuid>"}}}'
