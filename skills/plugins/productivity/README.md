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
