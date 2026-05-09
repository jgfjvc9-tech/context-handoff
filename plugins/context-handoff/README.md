# Context Handoff

Context Handoff is a Codex plugin that helps long-running sessions continue in a new thread by generating structured handoff summaries and ready-to-send starter prompts.

## Why

Long Codex sessions can accumulate important context: goals, decisions, file paths, commands, partial work, and user preferences. When a new thread is needed, a careful handoff summary lets the next session continue without restarting from scratch.

## Features

- Generate compact handoff summaries.
- Preserve project goals, current state, completed work, important files, commands, and user preferences.
- Produce a starter prompt that can be pasted into a new Codex thread.
- Provide a simple script for saving handoff notes locally.

## Plugin Structure

```text
context-handoff/
  .codex-plugin/
    plugin.json
  skills/
    context-handoff/
      SKILL.md
  scripts/
    save_handoff.ps1
  examples/
    handoff-example.md
```

## Example Prompts

```text
Use Context Handoff to create a handoff summary for this session.
```

```text
Prepare a new Codex thread starter prompt from the current context.
```

```text
Compress this project context so another Codex session can continue.
```

## Roadmap

- Save handoff summaries to a configurable local directory.
- Add templates for coding, research, writing, and data-analysis sessions.
- Explore Codex hooks or automation APIs if they become available for long-context detection or thread creation.

## License

MIT
