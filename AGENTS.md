# AGENTS.md

This file provides guidance to Codex (claude.ai/code) when working with code in this repository.

## What this repo is

A personal ops/tooling repo, not an application. It holds local infrastructure setup scripts (Docker, Kubernetes, Ollama), MCP server definitions, a library of Cursor Agent Skills, and two git-submodule tools. There is no root build, lint, or test system. Each subdirectory is largely independent and has its own README, which is the source of truth for that piece.

## Commands

There is no root Makefile, package.json, or test runner. Work is done per subdirectory:

- Local service stacks follow a `start.sh` / `stop.sh` pattern (plus `cleanup.sh` where data should be removed): `gateways/agentgateway/`, `observability/langfuse/`, `security/keycloak/`, `security/secrets/`. Keycloak also needs `setup-realm.sh` after `start.sh`.
- Docker stacks: `docker compose -f containers/redis/docker-compose.yml up -d` (Redis on host port 6380).
- Local models: `bash local_models/setup.sh` (macOS) or `setup-ubuntu.sh` (Linux). Ollama is on `:11434`, Ollaya on `:11435`.
- Install a skill into a project: `bash skills/setup.sh -C <project> <skill-id>`. Use `-l` to list, `-a` for all, `-m symlink` to link back to this repo instead of copying.
- Generate a project MCP config: `node mcps/scripts/emit-mcp-json.cjs <server-id>` (`--list` to see ids, `--merge <file>` to update an existing `.cursor/mcp.json`).
- Submodule tools: run them from inside their directory, e.g. `cd tools/a2a-inspector && bash scripts/run.sh`, `cd tools/mcp-inspector/clients/web && npm run dev`. Their own docs cover tests and linting; this repo does not wrap them.

Shell scripts that share code source a `common.sh` (`gateways/agentgateway/common.sh`, `observability/langfuse/common.sh`, `security/secrets/common.sh`). Don't execute those directly.

## Architecture: how the pieces relate

- **Skills library (`skills/`)** is a source catalog, not something Cursor reads from here. Each skill is `skills/<name>/SKILL.md` (or a loose `.md` file) with `name` and `description` front matter. `skills/setup.sh` discovers them and copies or symlinks them into a target project's `.cursor/skills/`. Adding a skill means adding a file here, not registering it anywhere else.
- **MCP definitions (`mcps/`)**: `mcps/servers/<id>.json` are canonical fragments. The emitter turns them into `.cursor/mcp.json` for a project. `${ENV_NAME}` placeholders are expanded by the emitter from `mcps/.env` or the shell. Cursor itself expects `${env:NAME}` in hand-edited files. Global Cursor servers live in `~/.cursor/mcp.json` and are not managed by this repo. `.cursor/mcp.json` is gitignored.
- **Service stacks** are independent and each binds a fixed local port. They are meant to be used together, so ports matter:
  - Redis `6380` (used by `mcps/maverick-mcp`), so it doesn't clash with Langfuse's Redis on `6381`.
  - Langfuse `3100`, agentgateway `4000`, Keycloak `18080`, OpenBao `18200`, Jarvis Registry UI `19080`, Ollama `11434`, Ollaya `11435`.
  - Kubernetes-based stacks (Keycloak, secrets, Jarvis, solo_agent_registry) run in Rancher Desktop. Each has its own namespace, and a `start.sh` that port-forwards.
- **Secrets flow**: `security/secrets/` runs OpenBao. External Secrets copies values from it into Kubernetes Secrets. `security/keycloak/setup-realm.sh` and the Jarvis install depend on secrets already existing (`jarvis/registry-env`). Start secrets and Keycloak before Jarvis.
- **Jarvis Registry (`registry/jarvis/`)** is the one component that depends on the others. Its auth points at local Keycloak (`mcp-gateway` realm), and it uses bundled MongoDB, Redis, and Weaviate. Its `setup.sh` generates the `registry-env` secret.
- **Nested projects**: `mcps/maverick-mcp/` is a separate project with its own `AGENTS.md`, `AGENTS.md`, and Makefile. Follow its docs, not these notes, when working there. Same for `tools/a2a-inspector` and `tools/mcp-inspector`, which are submodules pinned to upstream commits. Don't commit feature work inside them.

## Conventions

- Scripts use `set -euo pipefail` and must run under macOS `/bin/bash` 3.2 (no bash 4+ features). `skills/setup.sh` and `mcps/scripts/project-pick-mcp.sh` state this explicitly.
- Each new service directory gets its own `README.md`, and the root `README.md` table is updated to match. The `containers/` and `gateways/` READMEs also list their services.
- Keep ports in the README tables accurate. Several services are chosen to avoid each other.
- The repo's `.gitignore` excludes `.env` files, `.cursor/mcp.json`, `security/secrets/.bao-init.json` (OpenBao init keys), and the agentgateway `data/` and `bin/` dirs. Keep secrets out of the tracked files.


## vexp - Context-Aware AI Coding <!-- vexp v3.5.5 -->

### Context strategy: call run_pipeline ONCE at task start
If the task already names the files/symbols to touch, skip run_pipeline. Otherwise one
`run_pipeline({ "task": "..." })` returns ranked pivot files with line ranges and
blast radius. Do NOT open files one by one to find your way around - every extra
tool call costs a turn. Call it again ONLY when the task moves to a new area.
`get_skeleton` for files to understand, not edit. `verify_done` before calling a
multi-file task complete, then RUN the tests it names.

### Query shape (do this)
Anchor the task on real identifiers (ClassName, functionName) or file paths:
`run_pipeline({ "task": "fix JWT expiry in AuthService.validateToken" })`

vexp runs entirely on this machine, index in `.vexp/`;
`run_pipeline` transmits nothing to any external service.
On `status: "degraded"` or 0 pivots the index is still building - use your own tools.
For literal string sweeps use your native search - do NOT route text sweeps through vexp.
Repo SOURCE only: logs, dist/, node_modules/ and files outside the repo are NOT indexed.
<!-- /vexp -->