# Skills and plugins

This folder contains two items:

- **Skills.** Your skill library. Each skill is a folder that contains a `SKILL.md` file.
- **Plugins.** Claude Code plugins to try. This repo does not install them. You install them with the Claude Code plugin command. Each category has its own README.

## Skills

### Install a skill

Run this command from the repo root. Replace `<project>` with the path to your project:

```bash
bash skills/setup.sh -C <project> general
```

To install more than one skill, add more names:

```bash
bash skills/setup.sh -C <project> general ui
```

Reload the Cursor window after you install a skill.

Other options:

| Option | Action |
|--------|--------|
| `-l` | List all skills. |
| `-a` | Install all skills. |
| `-m symlink` | Link to this repo. Do not copy the files. |

### Available skills

| Skill | What it adds |
|-------|--------------|
| `general` | Default rules for senior engineers. Covers principles, output style, code and README rules, and Mermaid diagrams for agent flows. |
| `ui` | Rules for Next.js and HC2-UI. Covers execution and communication, site header links, the Reports proxy, downloads, and AG Grid. |

### Add a skill

1. Create a folder under `skills/`. For example, `skills/my-skill/`.
2. Create `SKILL.md` in that folder.
3. Add `name` and `description` at the top of `SKILL.md`.

Do not add a separate `.md` file for a plugin in this folder. `setup.sh` treats every other `.md` file as a skill. Put plugin notes in the plugin category READMEs.

## Plugins

A plugin is a package. It can contain skills, slash commands, subagents, hooks, and MCP servers.

| Category | Plugins | Docs |
|----------|---------|------|
| Productivity | caveman, i-have-adhd | [README](plugins/productivity/README.md) |
| Product development | superpowers, elephant-goldfish-model, claude-code-setup, ponytail | [README](plugins/product_development/README.md) |
| UX | unslop, hallmark | [README](plugins/ux/README.md) |
| Dev | karpathy-guidelines | [README](plugins/dev/README.md) |
| Security | None yet | [README](plugins/security/README.md) |
