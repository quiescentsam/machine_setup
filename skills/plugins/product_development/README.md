# Product development plugins

Plugins that help you design, build, and review software.

Each plugin sits under one status heading. Move a plugin to a different heading when its status changes.

## Trying (installed)

None yet.

## Rejected

None yet.

## Loved it

None yet.

## Yet to try

### superpowers

Adds a skill library for structured development. Covers brainstorming, planning, test-driven development, debugging, and code review.

- Install in Claude Code: `/plugin install superpowers@claude-plugins-official`
- Install from the terminal: `claude plugin install superpowers@claude-plugins-official`
- Source: https://github.com/obra/superpowers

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

## What to Build

These are books, not plugins. They are not installed with Claude Code. Each book has one status. Move a book when you finish it or drop it.

### Yet to read

- **The Mom Test** by Rob Fitzpatrick. Covers how to talk to customers and learn whether an idea is good, without being misled. Source: https://momtestbook.com/
  - Skill to try: `npx skills add wondelai/skills --skill mom-test --agent claude-code` (repo: https://github.com/wondelai/skills)
- **Competing Against Luck** by Clayton M. Christensen and others. Covers the "jobs to be done" idea: customers hire a product to do a job. The search did not confirm this author list. Check the book before you buy.
  - Skill to try: `npx skills add wondelai/skills --skill jobs-to-be-done --agent claude-code` (repo: https://github.com/wondelai/skills)
- **Inspired: How to Create Tech Products Customers Love** by Marty Cagan. Covers how strong product teams work. Source: https://svpg.com/products-and-people
  - Skill to try: `npx skills add wondelai/skills --skill inspired-product --agent claude-code` (repo: https://github.com/wondelai/skills)

### Reading

None yet.

### Finished

None yet.

## Validating your idea

These are books, not plugins. They are not installed with Claude Code. Each book has one status. Move a book when you finish it or drop it.

### Yet to read

- **The Lean Startup** by Eric Ries. Covers the build, measure, learn loop. It shows how to test an idea with small experiments before you invest in it.
  - Skill to try: `npx skills add wondelai/skills --skill lean-startup --agent claude-code` (repo: https://github.com/wondelai/skills)
- **Sprint** by Jake Knapp, John Zeratsky, and Braden Kowitz. Covers a five-day process to answer a key business question with a prototype and real users.
  - Skill to try: `npx skills add pmprompt/claude-plugin-product-management --skill design-sprint --agent claude-code` (repo: https://github.com/pmprompt/claude-plugin-product-management, MIT license per listing)

### Reading

None yet.

### Finished

None yet.

## Getting users to come back

These are books, not plugins. They are not installed with Claude Code. Each book has one status. Move a book when you finish it or drop it.

### Yet to read

- **Hooked** by Nir Eyal. Covers the trigger, action, variable reward, and investment loop that builds habit-forming products.
  - Skill to try: `npx skills add wondelai/skills --skill hooked-ux --agent claude-code` (repo: https://github.com/wondelai/skills)
- **Tiny Habits** by BJ Fogg. Covers how to build a lasting habit by starting very small and attaching it to an existing routine.
  - Skill to try: no GitHub skill found for the book itself. A standalone Tiny Habits skill is on ClawHub (https://clawhub.ai/skills/tiny-habits). A related skill is `improve-retention` in https://github.com/wondelai/skills.

### Reading

None yet.

### Finished

None yet.

## What to improve

These are books, not plugins. They are not installed with Claude Code. Each book has one status. Move a book when you finish it or drop it.

### Yet to read

- **Lean Analytics** by Alistair Croll and Benjamin Yoskovitz. Covers how to pick the one metric that matters at each stage of a startup, and how to use data to decide what to change.
  - Skill to try: `npx skills add wondelai/skills --skill lean-analytics --agent claude-code` (repo: https://github.com/wondelai/skills)
- **Continuous Discovery Habits** by Teresa Torres. Covers weekly customer interviews and small experiments, so the product team keeps learning what to improve.
  - Skill to try: `continuous-discovery` in https://github.com/menkesu/awesome-pm-skills. Install steps are not confirmed. Check the repo README first.

### Reading

None yet.

### Finished

None yet.
