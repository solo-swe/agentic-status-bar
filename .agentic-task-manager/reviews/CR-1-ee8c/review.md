+++
id = "01a1edae-725d-746b-8062-13f768adee8c"
number = 1
title = "Proposal: support more coding agents than Claude Code"
status = "open"
tasks = ["ASB-115"]
author = "claude:d7ddfe3a"
reviewers = []
created = 2026-11-18T08:03:15Z
updated = 2026-11-18T08:03:15Z
+++

The proposal for showing other coding agents next to Claude Code, in `doc/design/agent-providers.md`.

- 25 Claude Code assumptions mapped across the hook, state file, transcripts, registry, processes and UI.
- Codex, Copilot CLI, opencode, Gemini CLI, Cursor, Amp, Aider and others researched, with sources.
- A provider abstraction, an optional `agent` field (no schema bump, conformance unchanged), a feasibility table and
  an order (Cursor guard, the abstraction, Codex, Copilot, opencode, …), and 38 tasks.

**Please answer the 7 open questions at the end of the document**, and comment on anything else.
