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

### elephant-goldfish-model

Adds a Google plugin for designing and reviewing software with agents. One long session writes the design document. Then new sub-agents review it. The reviewers do not see the earlier conversation.

- Install: `claude plugin marketplace add google/elephant-goldfish-model`, then `claude plugin install egm@egm`
- Source: https://github.com/google/elephant-goldfish-model

### claude-code-setup

Analyzes a codebase. Then it recommends Claude Code automation for that codebase. Examples are hooks, skills, MCP servers, and subagents. Anthropic made this plugin.

- Install in Claude Code: `/plugin install claude-code-setup@claude-plugins-official`
- Install from the terminal: `claude plugin install claude-code-setup@claude-plugins-official`

### ponytail

Adds a minimalism style for AI-written code. It keeps changes small. It uses hooks that run on every session, so Node must be on your PATH.

- Install in Claude Code: `/plugin marketplace add DietrichGebert/ponytail`, then `/plugin install ponytail@ponytail`
- Source: https://github.com/DietrichGebert/ponytail

### agent-skills

A collection of skills for building software with agents. Install the skills you need. Run the list step first, so you see what the repo offers.

- List skills: `npx skills add vercel-labs/agent-skills --list`
- Install: `npx skills add vercel-labs/agent-skills --skill <name> -a claude-code`
- Source: https://github.com/vercel-labs/agent-skills. Search results did not confirm this repo's contents or license. Check the README before you install.
