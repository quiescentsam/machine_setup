# Productivity plugins

Plugins that change how Claude works with you. They make replies shorter or easier to act on.

Each plugin sits under one status heading. Move a plugin to a different heading when its status changes.

## Trying (installed)

None yet.

## Rejected

None yet.

## Loved it

None yet.

## Yet to try

### caveman

Adds a terse output style. It cuts filler words from replies. The main project covers Claude Code and other agents.

- Install in Claude Code: `/plugin marketplace add JuliusBrussee/caveman`, then `/plugin install caveman@caveman`
- Source: https://github.com/JuliusBrussee/caveman

### i-have-adhd

Adds an output style for readers with ADHD. The answer comes first. Steps are numbered. The response has no preamble and no closing text.

- Install in Claude Code: `claude plugin marketplace add ayghri/i-have-adhd`, then `claude plugin install i-have-adhd@i-have-adhd`
- Activate: type `/i-have-adhd`. The skill does not turn on by itself.
- Stop: say "stop adhd mode" to return to the default style.
- Source: https://github.com/ayghri/i-have-adhd

### graphify

Builds a knowledge graph of a project, so Claude can read the structure before it reads the files. Run `/graphify .` in Claude Code to build the graph.

- Install: `pip install graphifyy && graphify install`. The package name has two y's. The command is `graphify`.
- Requires Python 3.10 or later, and Claude Code.
- Always-on use (optional): `graphify claude install` once per project. Remove it with `graphify claude uninstall`.
- Check first: the hook install (`graphify hook install`) writes a Stop hook to `~/.claude/settings.json`. A security scanner flagged this. Review it before you run it.
- Source: https://github.com/safishamsi/graphify. The owner also appears as Graphify-Labs. The canonical repo is not confirmed.

### headroom

A Claude Code plugin. It registers startup hooks for Claude Code. It is a hook bundle, not a standalone skill.

- Install: `/plugin marketplace add headroomlabs-ai/headroom`, then `/plugin install headroom@headroom-marketplace`
- Alternative listing: `/plugin marketplace add chopratejas/headroom`, then the same install step
- Source: https://github.com/headroomlabs-ai/headroom. Listings disagree on the owner. Check the README before you install.

### archify

Creates architecture diagrams from a description of your system. Use it to plan and explain a design.

- Install for Claude Code, global: `npx skills add tt-a1i/archify -g`
- Install with an explicit, non-interactive form: `npx -y skills add tt-a1i/archify --skill archify --agent claude-code --global --copy --yes`
- Manual: copy the skill into `~/.claude/skills/` or `.claude/skills/`.
- Source: https://github.com/tt-a1i/archify. Reported MIT license. Star counts vary by site. One listing named "Archify" is a different, security-related skill. Use the tt-a1i repo.

### brag

A Claude Code skill. It runs as `/brag` and records your work accomplishments. The most direct match found is `latent-spaces/brag`. Other repos also use the name.

- Install: `git clone https://github.com/latent-spaces/brag` into your Claude Code skills folder. Restart Claude Code after you copy it.
- Other matches: `NousResearch` (in the `hermes-agent` repo, under `optional-skills/creative/brag`), and `mohitagw15856/pm-claude-skills` (`--skill brag-doc`).
- Source: https://github.com/latent-spaces/brag. Search results did not confirm this repo's README. Check it before you install.
