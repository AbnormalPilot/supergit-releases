---
name: setup
description: Use when the supergit tools are missing or fail with "command not found", when the user wants to install or sign in to supergit, start version control for a board folder, or connect KiCad.
---

# Set up supergit

1. Is it installed? Run `supergit --version`. If not, install it (it puts `supergit` in `~/.local/bin`):
   - macOS, Linux: `curl -fsSL https://raw.githubusercontent.com/AbnormalPilot/supergit-releases/main/install.sh | sh`
   - Windows (PowerShell): `irm https://raw.githubusercontent.com/AbnormalPilot/supergit-releases/main/install.ps1 | iex`
   Ask before running an installer. Afterwards the agent may need a restart to start the `supergit` MCP server.
2. Start version control in the board's folder: `supergit init`, then a first `supergit commit -m "..."`.
3. Share it: the user signs in with `supergit login` (it opens the browser; let them do it), creates the
   repository on app.supergit.io, then `supergit remote add origin <clone URL>` and `supergit push`.
4. KiCad 9 or newer: `supergit kicad-plugin` adds Commit, Check, What changed, Sync and History buttons to
   the PCB editor. The user must turn on Preferences > Plugins > Enable IPC API server in KiCad.
5. The hosted tools (`supergit-cloud`) sign in through the browser the first time they are used.
