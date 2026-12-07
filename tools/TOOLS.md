# Local tools

Upstream projects, kept as git submodules pinned to a commit.

| Tool | Directory | Local URL |
|------|-----------|-----------|
| A2A Inspector | [`a2a-inspector/`](a2a-inspector/) | http://127.0.0.1:5001 |
| MCP Inspector | [`mcp-inspector/`](mcp-inspector/) | http://127.0.0.1:6274 |

## Run

### A2A Inspector

```bash
cd tools/a2a-inspector
bash scripts/run.sh
```

Stop: press `Ctrl+C` in the same terminal.

### MCP Inspector

```bash
cd tools/mcp-inspector/clients/web
npm run dev
```

Stop: press `Ctrl+C` in the same terminal.

## Install and update

Run these from the skills repo root.

### First-time setup

```bash
git submodule update --init tools/a2a-inspector tools/mcp-inspector   # or: git clone --recurse-submodules <repo>

cd tools/a2a-inspector
UV_NATIVE_TLS=1 uv sync
cd frontend && npm install && cd ../..

cd tools/mcp-inspector
npm install
```

`UV_NATIVE_TLS=1` is only needed if PyPI certificate checks fail on your network.

### Update to latest upstream

```bash
git submodule update --remote tools/a2a-inspector tools/mcp-inspector

cd tools/a2a-inspector && UV_NATIVE_TLS=1 uv sync && cd frontend && npm install && cd ../../..
cd tools/mcp-inspector && npm install && cd ../..

git add .gitmodules tools/a2a-inspector tools/mcp-inspector   # commit to record the new pin
```

Do not commit feature work inside `tools/`. Those directories are upstream projects.

## To try

Tools that are not in this repo yet. Each tool sits under one status heading. Move a tool to a different heading when its status changes.

### Trying (installed)

None yet.

### Rejected

None yet.

### Loved it

None yet.

### Yet to try

#### OmniRoute

An AI gateway. It gives one local endpoint for many model providers. OpenAI-compatible clients can call it.

- Install with npm: `npm install -g omniroute`, then run `omniroute`. Use Node 22 or another version the package supports. Node 23 is not supported.
- Install with Docker: `docker run -p 20128:20128 diegosouzapw/omniroute`
- Local URL after start: http://localhost:20128
- Source: https://github.com/diegosouzapw/OmniRoute (not confirmed. Forks also exist, such as `v0l/OmniRoute`. Check the README before you install.)

#### gitingest

Turns a Git repo into one text file that an LLM can read. It prints the code, the directory tree, and the file contents in one dump.

- Install with pip: `pip install gitingest`
- Install with Homebrew: `brew install gitingest`
- Private repos: pass a GitHub token with `--token` or set it as an environment variable.
- Source: https://github.com/coderamp-labs/gitingest

#### gitdiagram

Turns a GitHub repo into an interactive architecture diagram.

- Hosted option, for Claude Code: `claude mcp add` with the server at `gitdiagram.com/mcp`. The listing also shows a plugin install from the `ahmedkhaleel2004/gitdiagram` marketplace.
- Self-host: clone the repo, install dependencies with Bun, copy the environment template, then run `bun run dev` and open http://localhost:3000.
- Self-host needs Cloudflare R2, Upstash Redis, and an OpenAI or OpenRouter API key.
- Source: https://github.com/ahmedkhaleel2004/gitdiagram. Other repos mirror it, such as `cemdrk/gitdiagram` and `martin226/gitdiagram`. Check the README before you install.

#### gitreverse

Turns a public GitHub repo into one prompt for AI coding tools such as Cursor or Claude Code. It can also read a live website.

- Hosted: open gitreverse.com. Or change `github.com` to `gitreverse.com` in a repo URL, for example `gitreverse.com/owner/repo`.
- Self-host: clone the repo and install with pnpm. Supabase and a GitHub token are optional.
- Source: https://github.com/filiksyos/gitreverse. Sources disagree on pricing. Check the README and the site before you rely on it.

#### agenttrail

Real-time observability for AI coding agents. It shows a live board of what the agent does. It supports Claude Code, OpenAI Codex, and Cursor.

- Run in a repo: `cd your-repo`, then `npx agenttrail`. The browser opens the live board.
- One-time setup: `npx agenttrail init`. It adds conventions to `CLAUDE.md` and `AGENTS.md`, creates `PLAN.md`, and installs local Claude Code hooks. Review these changes before you commit them.
- Source: not confirmed. The listing is https://osrepos.com/repo/sodiumsun-agenttrail. Several unrelated projects use the name, so confirm the repo before you install.
