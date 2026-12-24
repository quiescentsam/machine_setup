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

To install more than one skill, add more names after it.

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

### Add a skill

1. Create a folder under `skills/`. For example, `skills/my-skill/`.
2. Create `SKILL.md` in that folder.
3. Add `name` and `description` at the top of `SKILL.md`.

Do not add a separate `.md` file for a plugin in this folder. `setup.sh` treats every other `.md` file as a skill. Put plugin notes in the plugin category READMEs.

## Plugins

A plugin is a package. It can contain skills, slash commands, subagents, hooks, and MCP servers.

Open [plugins/index.html](plugins/index.html) in a browser for a map of all plugins, with one line for each.

| Category | Plugins | Docs |
|----------|---------|------|
| Productivity | caveman, i-have-adhd, graphify, headroom, archify, brag | [README](plugins/productivity/README.md) |
| Product development | None yet | [README](plugins/product_development/README.md) |
| UX | unslop, UI UX Pro Max, hallmark, thinking-orbs, Frontend Design, Taste, Impeccable, GSAP skills, Emil Kowalski's skills, Three.js skills, ThreeUI, Meng To's Skills | [README](plugins/ux/README.md) |
| Dev | superpowers, karpathy-guidelines, elephant-goldfish-model, claude-code-setup, ponytail, agent-skills | [README](plugins/dev/README.md) |
| Security | security-audit-skill | [README](plugins/security/README.md) |
| Hooks | None yet | [README](plugins/hooks/README.md) |

### Add a plugin

1. Pick a category folder under `plugins/`. If none fits, create `plugins/<category>/README.md` with the same status headings as the others, and add a row for it to the table above.
2. In that category README, add a `### <plugin-name>` section under **Yet to try**. Include a one-line description, the install command, and the source URL.
3. Add the plugin name to the category's row in the table above. In `plugins/index.html`, add it to the map and add its line.
4. To install it in Claude Code, run the marketplace and install commands from the plugin's section:

   ```text
   /plugin marketplace add <owner>/<repo>
   /plugin install <plugin-name>@<marketplace-name>
   ```

   Then move its section under **Trying (installed)**, and update its status in `plugins/index.html`.

### Remove a plugin

1. Uninstall it from Claude Code:

   ```text
   /plugin uninstall <plugin-name>@<marketplace-name>
   ```

   To disable it without uninstalling it, use `/plugin disable <plugin-name>@<marketplace-name>`. If nothing else uses the marketplace, remove that too with `/plugin marketplace remove <marketplace-name>`.
2. If the plugin is installed in Codex too, remove its `[plugins."<plugin-name>@<marketplace-name>"]` entry from `~/.codex/config.toml`.
3. In the category README, move its section under **Rejected** with a one-line reason. To drop it from the catalog entirely, delete the section instead and remove the name from the table above. Update or delete its entries in `plugins/index.html` to match.
