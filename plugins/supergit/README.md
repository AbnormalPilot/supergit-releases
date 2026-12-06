# supergit for Claude Code and Codex

Version control for circuit boards, for AI coding agents. With this plugin, Claude Code or Codex can see
what changed in a KiCad, EasyEDA or Altium board by part, net and track, check it for shorts and
unconnected tracks (and KiCad's DRC when KiCad is installed), commit with the reason attached, merge
branches without breaking connections, and review design reviews hosted on app.supergit.io.

## What it adds

- **`supergit` MCP server**: the local `supergit mcp`, working on the board folder you are in. It needs the
  `supergit` command; the `setup` skill installs it.
- **`supergit-cloud` MCP server**: app.supergit.io's hosted tools (repositories, design reviews, issues).
  It signs in through your browser the first time it is used.
- **Skills**: `pcb-version-control` (status, diff, check, note, commit, branch, merge, tag, push),
  `review-board-change` (review a commit, branch or hosted design review) and `setup`.

## Install

Claude Code:

```
/plugin marketplace add AbnormalPilot/supergit-releases
/plugin install supergit@supergit
```

Codex:

```
codex plugin marketplace add AbnormalPilot/supergit-releases
codex plugin add supergit@supergit
```

Then ask, for example: "what changed in this board since the last commit?"
