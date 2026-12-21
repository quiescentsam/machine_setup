# Hooks plugins

Plugins whose main job is to add hooks: commands Claude Code runs on events such as session start, prompt submit, or before and after a tool call.

Each plugin sits under one status heading. Move a plugin to a different heading when its status changes.

## Trying (installed)

None yet.

## Rejected

None yet.

## Loved it

None yet.

## Yet to try

None yet.

## Add a hook

A hook is a command the agent runs on an event. Common events are `SessionStart`, `UserPromptSubmit`, `PreToolUse`, `PostToolUse`, and `Stop`.

1. Pick where it applies:
   - Claude Code, all projects: `~/.claude/settings.json`
   - Claude Code, one project: `<project>/.claude/settings.json`. For a personal hook that is not committed, use `<project>/.claude/settings.local.json`.
   - Codex: `~/.codex/hooks.json`
2. Add an entry under `hooks.<Event>`. Both tools use the same shape:

   ```json
   {
     "hooks": {
       "SessionStart": [
         {
           "hooks": [
             { "type": "command", "command": "bash /path/to/script.sh", "timeout": 5 }
           ]
         }
       ]
     }
   }
   ```

   For tool events (`PreToolUse`, `PostToolUse`), add `"matcher": "<ToolName>"` next to the inner `hooks` list, for example `"matcher": "Bash"`.
3. Check that the file is still valid JSON: `python3 -m json.tool <file> >/dev/null`
4. Start a new session. In Claude Code, run `/hooks` to confirm the hook is listed.

A hook from a plugin is installed with the plugin. Do not copy it into `settings.json` too.

## Remove a hook

1. Find it: `grep -n '<script or command>' ~/.claude/settings.json ~/.codex/hooks.json <project>/.claude/settings*.json`
2. Delete its `{ "type": "command", ... }` object. If that leaves an empty `hooks` list, delete the enclosing object too. If that leaves the event's list empty, delete the event key.
3. Check that the file is still valid JSON: `python3 -m json.tool <file> >/dev/null`
4. Start a new session. In Claude Code, run `/hooks` to confirm the hook is gone.

If the hook came from a plugin, uninstall or disable the plugin instead. See [Remove a plugin](../../README.md#remove-a-plugin).
