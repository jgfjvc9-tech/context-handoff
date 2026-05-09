---
name: context-handoff
description: Use when the user wants to continue a long Codex conversation in a new thread, preserve session memory, create a handoff summary, compress project context, or prepare a starter prompt for another Codex session.
---

# Context Handoff

Create a compact but complete handoff summary that lets a new Codex thread continue the work with minimal lost context.

## When To Use

Use this skill when the user mentions any of these intents:

- The current context is getting long.
- They want to open a new Codex window or thread.
- They want to preserve memory before switching sessions.
- They ask for a handoff, continuation prompt, project summary, or context compression.
- They want another agent/session to continue the work.

## Handoff Format

Return a markdown handoff with these sections:

```md
# Codex Handoff Summary

## Current Goal

## User Preferences

## Completed Work

## Current State

## Important Files And Paths

## Commands And Results

## Decisions Made

## Open Questions Or Risks

## Next Steps

## Starter Prompt For New Codex Thread
```

## Rules

- Keep the summary compact enough to paste into a new thread.
- Preserve exact file paths, branch names, repository names, command names, output artifact paths, issue numbers, PR numbers, and plugin names.
- Separate facts from assumptions.
- Do not invent completed work.
- Mention any missing context that the next session should verify.
- Make the starter prompt directly usable as the first message in a new Codex thread.
- If the user asks to save the handoff, provide the markdown content and save it to an appropriate workspace file when file access is available.

## Starter Prompt Guidance

The starter prompt should:

- Ask the new Codex thread to continue from the handoff.
- Include the user's main goal.
- Mention the most important files and current next step.
- Tell the new thread to ask for missing attachments only if required.

Example:

```text
Continue this Codex task from the handoff below. Preserve the user's preferences, do not redo completed work unless needed, inspect the referenced files first, and continue from the listed next steps.

[paste handoff summary here]
```
