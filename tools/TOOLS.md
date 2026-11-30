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
