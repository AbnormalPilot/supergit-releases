# supergit

Version control for circuit boards. supergit understands KiCad, EasyEDA and Altium files, so a diff
says "C1 moved 4.5 mm" instead of a thousand changed lines, and a merge that would break a connection
is refused.

This repository holds the downloads: the `supergit` command line for macOS, Windows and Linux, and
the KiCad plugin. Report problems in [Issues](../../issues).

## Install

**macOS and Linux**, in a terminal:

```
curl -fsSL https://raw.githubusercontent.com/AbnormalPilot/supergit-releases/main/install.sh | sh
```

**Windows**, in PowerShell:

```
irm https://raw.githubusercontent.com/AbnormalPilot/supergit-releases/main/install.ps1 | iex
```

Both check the download's SHA-256, install `supergit` (to `~/.local/bin`, or
`%LOCALAPPDATA%\Programs\supergit` on Windows), and install the KiCad plugin into every KiCad 9 or
newer they find. Run them again to update.

Prefer to download by hand? Take the file for your computer from
[the latest release](../../releases/latest). On macOS, a file downloaded in a browser is quarantined;
clear it with `xattr -d com.apple.quarantine supergit`.

## In KiCad

The installer puts the plugin in place. Then in KiCad:

1. **Preferences > Preferences > Plugins**: tick **Enable IPC API server**.
2. Restart the PCB editor. Five buttons appear on its toolbar: **Commit**, **Check**,
   **What changed**, **Sync** and **History** (a timeline of every version of the board).

The plugin is also in KiCad's Plugin and Content Manager format. To install and update it from
there instead: **Plugin and Content Manager > Manage...**, add the repository
`https://raw.githubusercontent.com/AbnormalPilot/supergit-releases/main/repository.json`, then install
**supergit**. It still needs the command line from the step above. Use one way or the other: both
at once show every button twice.

## In Claude Code and Codex

The official supergit plugin lets an AI agent commit, diff, check, merge and review boards by part,
net and track. It uses the `supergit` command installed above, and app.supergit.io for hosted reviews.

**Claude Code**:

```
/plugin install supergit --marketplace AbnormalPilot/supergit-releases
```

(On Claude Code before 2.1.275: `/plugin marketplace add AbnormalPilot/supergit-releases`, then
`/plugin install supergit@supergit`.)

**Codex**:

```
codex plugin marketplace add AbnormalPilot/supergit-releases
codex plugin add supergit@supergit
```

Then ask, for example: "what changed in this board since the last commit?"

## First steps

```
cd my-board                 # a KiCad project folder
supergit init
supergit commit -m "first version"
supergit diff               # after editing: what changed, part by part
supergit log
```

With an account on app.supergit.io, the same commands as GitHub's `gh`:

```
supergit login https://app.supergit.io
supergit repo create my-board      # becomes this folder's origin; then supergit push
supergit repo list / view / fork
supergit issue create -t "C1 overlaps R15" / list / view 3 / comment 3 -b "..." / close 3
```

In KiCad, `supergit kicad-plugin` adds Commit, Check, What changed, Sync, History and Terminal buttons to
the PCB editor, and from KiCad 11 to the schematic editor too (KiCad 10 allows plugin buttons only in the
PCB editor). Check runs KiCad's DRC on the board and its ERC on the schematic; Terminal is a window to type
these commands in, run in the board's folder.

`supergit --help` lists every command.

## Licence

MIT OR Apache-2.0, at your choice: [LICENSE-MIT](LICENSE-MIT), [LICENSE-APACHE](LICENSE-APACHE).
