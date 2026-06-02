#!/bin/sh
set -eu

export FASTMCP_HOST="${RADKIT_MCP_HOST:-0.0.0.0}"

set -- radkit-llm \
  --setting llm.mcp_server.service_config_path "${RADKIT_SERVICE_CONFIG:-service.config.direct}" \
  --setting llm.mcp_server.sandbox "${RADKIT_SANDBOX:-SUBPROCESS}" \
  --setting llm.mcp_server.mcp_log_dir "${RADKIT_MCP_LOG_DIR:-mcp-logs/}" \
  --setting llm.mcp_server.prompt_override_path "${RADKIT_PROMPT_FILE:-prompt.txt}" \
  --setting llm.mcp_server.profile_path "${RADKIT_PROFILE:-mcp-profile.py}" \
  --setting llm.mcp_server.port "${RADKIT_MCP_PORT:-8080}" \
  --setting llm.mcp_server.listen_addresses "[\"${RADKIT_MCP_HOST:-0.0.0.0}\"]"

if [ "${RADKIT_AUTO_APPROVE:-true}" = "true" ]; then
  set -- "$@" --setting llm.mcp_server.auto_approve True
fi

if [ -n "${RADKIT_LOGS_HOST_DIR:-}" ]; then
  set -- "$@" --setting llm.mcp_server.mcp_log_dir "/app/logs"
fi

set -- "$@" mcp-server

echo $@

exec "$@"