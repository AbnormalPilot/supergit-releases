---
name: pcb-version-control
description: Use when working on PCB or schematic files (KiCad .kicad_pcb/.kicad_sch, EasyEDA .json, Altium .PcbDoc/.SchDoc) in a folder that uses supergit, or when the user asks to commit, see what changed, branch, merge, tag a fab release, push or pull a board design.
---

# Version control for board designs with supergit

supergit is Git for circuit boards: it understands parts, nets and tracks, so diffs and merges are about
the design, not text lines. Work through the `supergit` MCP tools (the local server runs in this folder).
If they are missing, run the same commands in a shell with `supergit <command> --json`.

## Every change

1. `status`: which design files changed since the last commit.
2. `diff`: what changed, by part, net and track. Tell the user in their terms ("C1 went from 100µF to 220µF",
   "R10 moved 6 mm up"), not as file text.
3. `check` on each changed board: shorts, unconnected track ends, duplicate references (and KiCad's DRC
   when KiCad is installed). Report new problems before committing; do not hide them.
4. `note` the user's request and any design decision you made, so reviewers can see why.
5. `commit` with an `intent` that says what the change is for ("Give C4 room for a bigger cap").

Commit only when the user asks, or when they asked for a finished change.

## Branches, merges, releases

- Try an idea on a branch: `create_branch`, then `switch`. `switch` refuses while there are uncommitted changes.
- `merge` is all or nothing. If it reports conflicts, or refuses because the merge would break a connection,
  explain each one to the user and let them decide. Never edit board files by hand to force a merge.
- Tag what goes to the fab with `create_tag` (e.g. `rev-A`). Tags never move.
- `push` and `pull` talk to the remote (app.supergit.io by default). A push is refused if the remote has
  newer commits (pull first) or touches a file someone else locked (`locks`).
- Before reworking something that cannot be merged (a full re-route, say), `lock_file` it, and `unlock_file` after.

## Rules

- Never edit `.kicad_pcb`/`.kicad_sch` text to "fix" something the user should do in the editor, unless they ask.
- Altium files are binary: supergit never writes them during a merge; conflicts go to the user.
- Ask before `push`, `merge` or `create_tag`: they are visible to the team.
