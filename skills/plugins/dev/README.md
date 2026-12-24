# Dev plugins

Plugins that change how Claude writes and changes code.

Each plugin sits under one status heading. Move a plugin to a different heading when its status changes.

## Trying (installed)

None yet.

## Rejected

None yet.

## Loved it

### superpowers

Adds a skill library for structured development. Covers brainstorming, planning, test-driven development, debugging, and code review.

- Install in Claude Code: `/plugin install superpowers@claude-plugins-official`
- Install from the terminal: `claude plugin install superpowers@claude-plugins-official`
- Source: https://github.com/obra/superpowers

## Yet to try

### karpathy-guidelines

Coding guidelines inspired by Andrej Karpathy. They guide how Claude writes and changes code.

- Install in Claude Code: `/plugin marketplace add forrestchang/andrej-karpathy-skills`, then install the plugin from that marketplace. The plugin name is not confirmed.
- Install with the skills CLI, into the current project: `npx skills add forrestchang/andrej-karpathy-skills --skill karpathy-guidelines --agent claude-code`
- Source: https://github.com/forrestchang/andrej-karpathy-skills. Listings also name `multica-ai/andrej-karpathy-skills`. The canonical repo is not confirmed. Check the README before you install.
