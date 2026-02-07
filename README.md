# DuckDuckGo MCP Setup for Claude Code

Privacy-focused web search for Claude Code using DuckDuckGo. No API keys required.

## Features

- 🔒 **Privacy-first**: No tracking, no search history saved
- 🔑 **No API key**: Setup in seconds without registration
- 🆓 **Free**: 15,000 requests per month
- ⚡ **Fast**: Lightweight and responsive

## Quick Start

```bash
curl -sSL https://raw.githubusercontent.com/shoei05/duckduckgo-mcp-setup/main/setup.sh | bash
```

Or clone and run:

```bash
git clone https://github.com/shoei05/duckduckgo-mcp-setup.git
cd duckduckgo-mcp-setup
chmod +x setup.sh
./setup.sh
```

## Manual Installation

```bash
claude mcp add web-search -- npx duckduckgo-mcp-server
```

## Verification

```bash
claude mcp list
```

You should see:
```
web-search: npx duckduckgo-mcp-server - ✓ Connected
```

## Usage

In Claude Code, use the `/duckduckgo` skill or simply ask to search:

```
/duckduckgo Next.js 15 App Router tutorial
```

## Rate Limits

| Limit | Value |
|-------|-------|
| Requests per second | 1 |
| Requests per month | 15,000 (~500/day) |

## Comparison

| Feature | DuckDuckGo | Brave | Tavily |
|---------|-----------|-------|--------|
| API Key | ✗ | ✗ | ✓ |
| Free | ✓ | ✓ | Limited |
| Privacy | ⭐⭐⭐⭐⭐ | ⭐⭐⭐⭐ | ⭐⭐⭐ |
| Search Quality | ⭐⭐⭐ | ⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ |

## Best Use Cases

- API documentation research
- Error troubleshooting
- Library/package discovery
- Technical articles and tutorials

## Resources

- [DuckDuckGo MCP Server](https://github.com/zhsama/duckduckgo-mcp-server)
- [MCP Documentation](https://modelcontextprotocol.io/)
- [Claude Code Docs](https://code.claude.com/)

## License

MIT
