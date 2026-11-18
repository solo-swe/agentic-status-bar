+++
id = "01a1edae-79f1-743d-8e0c-fe43433fa44c"
number = 2
title = "Proposal: focus sessions in more terminals and apps"
status = "open"
tasks = ["ASB-116"]
author = "claude:d7ddfe3a"
reviewers = []
created = 2026-11-18T08:03:17Z
updated = 2026-11-18T08:03:17Z
+++

The proposal for focusing sessions in more terminals and apps than herdr, in `doc/design/focus-targets.md`.

- Today's herdr-only focus mapped; 14 targets researched (tmux, WezTerm, iTerm2, Ghostty, kitty, Terminal.app,
  Zellij, VS Code, Cursor, JetBrains, …), with sources.
- A layered focus model (the innermost layer recorded at hook time, outer layers resolved at click time), an optional
  `focus` field (no schema bump), a feasibility table, an order (layer model, app raise for all, tmux,
  WezTerm/kitty, iTerm2/Terminal.app, VS Code/Cursor, Ghostty), and 43 tasks.
- Since it was written, ASB-179 changed today's behavior: focus now raises the app herdr runs in before falling back
  to `termBundleId` (the "What a click does" and "Weak spots" sections say so).

**Please answer the 7 open questions at the end of the document**, and comment on anything else.
