# Context Handoff Marketplace

This repository is a Codex plugin marketplace containing the `context-handoff` plugin.

`context-handoff` helps long-running Codex sessions continue in a new thread by generating structured handoff summaries and ready-to-send starter prompts.

## Add To Codex

Use this repository as a Codex plugin marketplace source:

```text
jgfjvc9-tech/context-handoff
```

Leave the Git ref and sparse path fields empty unless you intentionally want a specific branch or subdirectory.

## Included Plugin

- `context-handoff`: create compact session handoff summaries for long Codex threads.

## Repository Layout

```text
.agents/
  plugins/
    marketplace.json
plugins/
  context-handoff/
    .codex-plugin/
      plugin.json
    skills/
      context-handoff/
        SKILL.md
```

## License

MIT
