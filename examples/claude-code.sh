#!/usr/bin/env bash
# Connect UniversalMCP flagship hub (access all linked apps at once):
claude mcp add --transport http universalmcp https://api.universalmcp.app/mcp

# Or connect individual OpenAPI / Swagger / REST APIs MCP servers directly:
claude mcp add --transport http stripe https://api.universalmcp.app/mcp/stripe
claude mcp add --transport http shopify https://api.universalmcp.app/mcp/shopify
claude mcp add --transport http hubspot https://api.universalmcp.app/mcp/hubspot

# Then launch `claude` and run `/mcp` to complete OAuth 2.0 sign-in.
