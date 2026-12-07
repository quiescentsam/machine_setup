# Security plugins

Plugins that review code and configuration for security risks.

Each plugin sits under one status heading. Move a plugin to a different heading when its status changes.

## Trying (installed)

None yet.

## Rejected

None yet.

## Loved it

None yet.

## Yet to try

### security-audit-skill

Turns the coding agent into a security auditor. It finds vulnerabilities in code. It writes reports as JSON, checked by a schema and two validators.

- Install: `npx skills add https://github.com/cloudflare/security-audit-skill --skill security-audit`
- Global install (for all projects): add `--global` to the command above.
- Activates when a request contains phrases such as "security audit" or "find vulnerabilities".
- Use it only on code you own or have permission to audit. The skill file has an authorized-use warning.
- Source: https://github.com/cloudflare/security-audit-skill (official Cloudflare repo, MIT license per the search results). Read `SKILL.md` before the first run.
