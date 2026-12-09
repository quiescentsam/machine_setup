# MCP servers

## Servers

Each file in `servers/` is one server. `_serverKey` sets the name in the client.

| Server | File | Upstream |
|--------|------|----------|
| Chrome DevTools | [`servers/chrome-devtools.json`](servers/chrome-devtools.json) | [ChromeDevTools/chrome-devtools-mcp](https://github.com/ChromeDevTools/chrome-devtools-mcp) |
| Obsidian | [`servers/obsidian.json`](servers/obsidian.json) | [davidatoms/obsidian-mcp-server](https://github.com/davidatoms/obsidian-mcp-server) |
| Playwright | [`servers/playwright.json`](servers/playwright.json) | [microsoft/playwright-mcp](https://github.com/microsoft/playwright-mcp) |
| Render | [`servers/render.json`](servers/render.json) | [Render MCP server](https://docs.render.com/docs/mcp-server) |

## Add a server to a project

Set `PROJECTS_ROOT` to the folder that holds your projects. The picker path is relative to it.

```bash
export PROJECTS_ROOT=~/Desktop/CODE
PICK="$PROJECTS_ROOT/machine_setup/mcps/scripts/project-pick-mcp.sh"
```

Run the picker from the project root. To use a different project, give the `-C <project>` option.

```bash
bash "$PICK"                                   # choose from a list
bash "$PICK" chrome-devtools                   # add Chrome DevTools
bash "$PICK" obsidian                          # add Obsidian
bash "$PICK" playwright                        # add Playwright
bash "$PICK" render                            # add Render
bash "$PICK" -t both playwright                # add to both clients
bash "$PICK" -C "$PROJECTS_ROOT/app" playwright  # add to another project
```

The `-t` option sets where the picker writes the server:

| Target | File | Client |
|--------|------|--------|
| `claude` (the default) | `<project>/.mcp.json` | Claude Code |
| `cursor` | `<project>/.cursor/mcp.json` | Cursor |
| `both` | both files | both clients |

The picker adds the new server to a file that is already there. It keeps the other servers. After the picker runs, reload Cursor or restart Claude Code.

To remove a server, give the `-r` option:

```bash
bash "$PICK" -r chrome-devtools                # remove Chrome DevTools
bash "$PICK" -r obsidian                        # remove Obsidian
bash "$PICK" -r playwright                      # remove Playwright
bash "$PICK" -r render                          # remove Render
bash "$PICK" -r -t both playwright              # remove from both clients
```

The `-r` option keeps the other servers. It does nothing if the server is not there.

## To try

### agent-reach

agent-reach gives your AI agent access to Twitter/X, Reddit, YouTube, GitHub, Bilibili, XiaoHongShu, and more. It uses one CLI. It needs no API fees.

To install it, do these steps:

1. Run `uv tool install https://github.com/Panniantong/Agent-Reach/releases/latest/download/agent-reach.zip`.
2. Run `agent-reach setup`.

More information:

- Docs: https://raw.githubusercontent.com/Panniantong/Agent-Reach/main/docs/install.md
- GitHub: https://github.com/Panniantong/Agent-Reach
