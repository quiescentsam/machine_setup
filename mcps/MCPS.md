# MCP servers

## Servers

| Server | Definition | Upstream |
|--------|------------|----------|
| Chrome DevTools | [`servers/chrome-devtools.json`](servers/chrome-devtools.json) | [ChromeDevTools/chrome-devtools-mcp](https://github.com/ChromeDevTools/chrome-devtools-mcp) |
| Obsidian | [`servers/obsidian.json`](servers/obsidian.json) | [davidatoms/obsidian-mcp-server](https://github.com/davidatoms/obsidian-mcp-server) |
| Playwright | [`servers/playwright.json`](servers/playwright.json) | [microsoft/playwright-mcp](https://github.com/microsoft/playwright-mcp) |
| Render | [`servers/render.json`](servers/render.json) | [Render MCP server](https://docs.render.com/docs/mcp-server) |

Each file in `servers/` is one server. `_serverKey` sets the name shown in the client.

## Add a server to a project

Run the picker from the project root, or pass `-C <project>`:

```bash
bash /path/to/skills/mcps/scripts/project-pick-mcp.sh                       # interactive
bash /path/to/skills/mcps/scripts/project-pick-mcp.sh playwright            # by id
bash /path/to/skills/mcps/scripts/project-pick-mcp.sh -t claude playwright  # target
bash /path/to/skills/mcps/scripts/project-pick-mcp.sh -C ~/code/app -t both playwright
```

`-t` chooses where the server is written:

| Target | File | Client |
|--------|------|--------|
| `claude` (default when not interactive) | `<project>/.mcp.json` | Claude Code |
| `cursor` | `<project>/.cursor/mcp.json` | Cursor |
| `both` | both files | both |

If the file already exists, the picker merges the new server and keeps the others. Reload Cursor or restart Claude Code afterward.

## To try

### agent-reach

Gives your AI agent access to read and search Twitter/X, Reddit, YouTube, GitHub, Bilibili, XiaoHongShu and more through one CLI, with no API fees.

- Install: `uv tool install https://github.com/Panniantong/Agent-Reach/releases/latest/download/agent-reach.zip` then `agent-reach setup`
- Docs: https://raw.githubusercontent.com/Panniantong/Agent-Reach/main/docs/install.md
- GitHub: https://github.com/Panniantong/Agent-Reach
