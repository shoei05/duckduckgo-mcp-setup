#!/bin/bash

# DuckDuckGo MCP Server Setup Script for Claude Code
# Privacy-focused web search without API keys

set -e

echo "🦆 DuckDuckGo MCP Server Setup for Claude Code"
echo "=============================================="
echo ""

# Check if Claude Code is installed
if ! command -v claude &> /dev/null; then
    echo "❌ Claude Code is not installed. Please install it first:"
    echo "   brew install claude-code"
    exit 1
fi

echo "✓ Claude Code found"

# Check current MCP servers
echo ""
echo "Current MCP servers:"
claude mcp list 2>/dev/null || echo "  (no servers configured)"

# Add DuckDuckGo MCP server
echo ""
echo "Adding DuckDuckGo MCP server..."
claude mcp add web-search -- npx duckduckgo-mcp-server

# Verify installation
echo ""
echo "Verifying installation..."
claude mcp list

echo ""
echo "✅ Setup complete!"
echo ""
echo "Usage:"
echo "  /duckduckgo <search query>   - Search the web"
echo ""
echo "Rate limits:"
echo "  - 1 request per second"
echo "  - 15,000 requests per month"
echo ""
echo "For more information, see:"
echo "  https://github.com/zhsama/duckduckgo-mcp-server"
