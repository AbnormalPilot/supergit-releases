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
newer they find.

**To update**, run the same line again, then restart KiCad: it replaces the command line and the
plugin and keeps your projects and sign-in. If you installed the plugin from KiCad's Plugin and
Content Manager, update it there too. If `supergit --version` still shows the old version, another
copy comes first on your PATH (`where.exe supergit` on Windows, `which -a supergit` elsewhere):
delete it.

Prefer to download by hand? Take the file for your computer from
[the latest release](../../releases/latest). On macOS, a file downloaded in a browser is quarantined;
clear it with `xattr -d com.apple.quarantine supergit`.

## In KiCad

The installer puts the plugin in place. Then in KiCad:

1. **Preferences > Preferences > Plugins**: tick **Enable IPC API server**.
2. Restart the PCB editor. Eight buttons appear on its toolbar:

| Button | What it does |
|---|---|
| **Commit** | Saves a version of the whole project (board, schematic, everything in the folder) with a message. The first time, it offers to start a repository. When a teammate saved a newer version, it says so and offers to pull it; **What changed** does too. |
| **Check** | Looks for shorts, unconnected track ends and duplicate references, and runs KiCad's DRC on the board and ERC on the schematic. Tracks with problems are selected. |
| **What changed** | Lists what changed since the last commit, part by part, and opens a picture of it. |
| **Sync** | Pulls your team's changes, then pushes yours. |
| **History** | A timeline of every committed version: drag along it to see the board as it was. Your work is put back when you close it. |
| **Terminal** | A small window for typing supergit commands, run in the project's folder (see below). |
| **Pull** | Brings in your team's commits on this branch and reloads the board. A conflict changes nothing and names the parts. |
| **Push** | Sends your commits to the website. It tells you when you have edits you have not committed yet. |

Branches are in **Tools > External Plugins**: **New branch** (made at your last commit, and you switch to it),
**Switch branch** (the board shows that branch's version) and **Merge** (brings another branch into this one). They
list your branches when they ask for a name. Commit your edits first: supergit will not switch or merge over them.

When a button goes wrong, **Tools > External Plugins > supergit: Send log** asks for one line about it and sends
the buttons' log to the supergit team (you need to have run `supergit login` once). You get an email when it is fixed.

From KiCad 11 the same buttons are in the schematic editor too. KiCad 10 lets plugins add buttons
only to the PCB editor, but Commit includes the schematic and Check runs ERC on it.

On Windows, KiCad's Python cannot draw the plugin's own windows, so there **Terminal** opens a
Command Prompt in the project's folder (save in KiCad before a commit; the board reloads when you
close it), and **History** opens the file's timeline on the website (push the project first).
If the buttons only flash a black window and do nothing, you have v0.1.0: run the installer again
and restart KiCad.

The plugin is also in KiCad's Plugin and Content Manager format. To install and update it from
there instead: **Plugin and Content Manager > Manage...**, add the repository
`https://raw.githubusercontent.com/AbnormalPilot/supergit-releases/main/repository.json`, then install
**supergit**. It still needs the command line from the step above. Use one way or the other: both
at once show every button twice.

## In EasyEDA Pro

Download `supergit-easyeda-v<version>.eext` from the latest release. In EasyEDA Pro (browser or desktop),
signed in to EasyEDA, open **Advanced > Extensions Manager**, click **Import** and pick the file. Then, on the
**Installed** tab, click supergit, open **Config** and tick **Allow interactive with external** (and **Show at
header menu** for a supergit menu in the top bar; otherwise it is under **Advanced**).

Then open a project and use the **supergit** menu: **Sign in**, **Link to a repository** (pick one of your
repositories or make a new one, then the branch), then **Commit**. **What changed** shows what a commit
would change, in a window inside EasyEDA. **History** opens the website. The extension only
reads your project: it never changes it. Your history shows on the website, with changes listed by
component and net.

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

## Using supergit in a terminal

**Open a terminal.** macOS: press Cmd+Space, type *Terminal*, press Enter. Windows: Start menu,
*PowerShell*. Linux: Ctrl+Alt+T, or your terminal app. Check supergit is there:

```
supergit --version
```

If it says `command not found` (Windows: "not recognized"), the folder it was installed in is not on
your PATH. Run the line for your computer once, then open a new terminal window:

```
# macOS (zsh)
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.zshrc

# Linux (bash)
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc

# Windows (PowerShell): the installer does this itself; first just open a new PowerShell window
$dir = "$env:LOCALAPPDATA\Programs\supergit"
$p = [Environment]::GetEnvironmentVariable('Path', 'User')
[Environment]::SetEnvironmentVariable('Path', "$p;$dir", 'User')
```

**Go to your project.** Every command works on the project folder you are in. `cd` moves you there,
`ls` shows what is in it (in PowerShell too):

```
cd ~/Documents/my-board                     # macOS and Linux
cd $HOME\Documents\my-board                 # Windows PowerShell
```

### Every day

```
supergit status                    # which files changed since the last commit
supergit diff                      # what changed: parts moved, nets renamed, tracks added
supergit check board.kicad_pcb     # shorts, open track ends, KiCad's DRC (ERC for a .kicad_sch)
supergit commit -m "Move C1 closer to U3"
supergit log                       # every version, newest first
supergit show <commit> board.kicad_pcb > old.kicad_pcb    # an old version, as a file
```

A commit takes every file in the folder except KiCad's own lock, backup and cache files.

On Windows, save an old version with `cmd /c "supergit show <commit> board.kicad_pcb > old.kicad_pcb"`:
PowerShell's own `>` writes the file in a text format KiCad cannot open.

### With a team

```
supergit login https://app.supergit.io      # once per computer: approve in the browser
supergit repo create my-board               # a new repository on the website, set as origin
supergit push                               # send your commits
supergit clone https://app.supergit.io/ana/my-board    # someone's repository, into ./my-board
supergit pull                               # their changes, merged into yours
```

- **Branches** try an idea without touching the main design: `supergit branch try-usb-c`,
  `supergit switch try-usb-c`, and later, from `main`, `supergit merge try-usb-c`. A merge that
  would break a connection stops and lists the conflicts instead.
- **Locks** stop two people editing the same board at once: `supergit lock board.kicad_pcb`,
  `supergit locks`, `supergit unlock board.kicad_pcb`.
- **Reviews** let someone check a change before it reaches `main`: push it on a branch, then open a review on
  the website. The owner can make this the only way in, under Settings > Reviews: then nobody can push
  to `main`, and a review needs another person's approval before it can be merged.
- **Tags** name a version, e.g. the one sent to the fab: `supergit tag rev-A`.
- **Issues** like GitHub's: `supergit issue create -t "C1 overlaps R15"`, `supergit issue list`,
  `supergit issue comment 3 -b "Fixed in rev-B"`, `supergit issue close 3`.

### Accounts

supergit remembers one account per server. `supergit whoami` shows which. To use another, sign out
of the website in your browser, sign in there as the other account, then run
`supergit login https://app.supergit.io` again.

### Someone else's repository

You can read any public repository, but only its owner and their collaborators can push to it. To
change it, fork it into your account and push there:

```
supergit repo fork                                       # prints your copy's address
supergit remote mine https://app.supergit.io/you/my-board    # on one line
supergit push mine
```

A remote with a wrong address can be fixed: `supergit remote mine <address> --replace`, or deleted:
`supergit remote mine --remove`.

Or ask the owner to add you under the repository's **Settings > Collaborators**.

### The Terminal button in KiCad

It runs supergit commands only, without typing `supergit` first: `status`, `log`, `pull`, `push`,
`issue list`. It always works in the open project's folder, and it saves the board before each
command and reloads it if a pull or switch changed it. For anything else (`cd`, copying files,
`git`), use your computer's terminal. Do not `clone` from it: the copy would land inside your project.

### When something goes wrong

| Message | What to do |
|---|---|
| `command not found: supergit` | Add its folder to your PATH (above), or run the installer again. |
| `this account may not write to that repository` | You are signed in as someone who cannot push there: `supergit whoami`, then fork it or ask to be a collaborator. |
| `sign in first` | `supergit login https://app.supergit.io` |
| push refused, not a fast-forward | Someone pushed first: `supergit pull`, then `supergit push`. |
| merge stopped with conflicts | Nothing was changed. Each conflict names the part or net; fix it in KiCad, commit, merge again. |
| the 3D view shows the board without parts | The parts' 3D models are not in the repository: commit the project's model folder (often `lib/3d-models`) too. |
| a KiCad button did nothing, or `KiCad is busy` | Press Esc in the editor to end the tool in use, then press the button again. If it still fails, send us the log (below). |

`supergit --help` lists every command, and `supergit <command> --help` explains one.

The KiCad buttons keep a log of what they did: `~/.config/supergit/logs/kicad-plugin.log` on macOS and
Linux, `%APPDATA%\supergit\logs\kicad-plugin.log` on Windows. Attach it (with **Report** on the website) when a
button did not work.

## On the website

[app.supergit.io](https://app.supergit.io) shows every repository like GitHub, but for boards: the
board, schematic and 3D view of each file at any version, a picture of what each commit changed,
design checks with every problem marked, reviews, issues and releases. Repositories are public or
private (only you and your collaborators); change it under **Settings**.

To put a project on the website: sign up, run `supergit login https://app.supergit.io` once, then
in the project's folder either `supergit repo create my-board` (makes it and connects it), or, for
a repository made with **New repository** on the website, `supergit remote origin
https://app.supergit.io/<you>/my-board`. Then `supergit push` (or the **Sync** button).

Already on GitHub? Paste the address of a public repository under **New repository** and its default
branch comes over with its history (only the latest version when that is longer than 2,000 commits).

The **Parts** tab next to the board lists every part with its quantity, value, places and footprint, and
downloads as a CSV. It works for KiCad and EasyEDA Pro boards.

To order a KiCad board, open its file and press **Manufacturing files**: a ZIP with Gerbers, drill
files, part positions, the parts list and the schematic as a PDF, for the version shown. Look through
the Gerbers before you order.

## Feedback

This is a beta. Report anything that is wrong, confusing or slow with **Report** at the top of
[app.supergit.io](https://app.supergit.io) (signed in): a problem, a suggestion or a feature you need. Say what
you did, what you expected, what happened, and `supergit --version`. Paste or attach screenshots, and for a KiCad
button its log (above). We email you when it is done, so add your email under **Email address** in the account menu.

## Licence

MIT OR Apache-2.0, at your choice: [LICENSE-MIT](LICENSE-MIT), [LICENSE-APACHE](LICENSE-APACHE).
