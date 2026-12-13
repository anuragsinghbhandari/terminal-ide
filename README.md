# Terminal IDE

A lightweight, keyboard-driven development environment built with **Vim, tmux and Ranger**.

Terminal IDE brings a file explorer, code editor and integrated terminal into a single persistent terminal workspace. Designed for remote development, headless servers, homelabs and low-resource Linux machines.

No graphical desktop. No Electron. No Neovim required.

## Preview

```text
┌──────────────────┬─────────────────────────────────┐
│ EXPLORER         │ EDITOR                          │
│                  │                                 │
│ project/         │ 1  using System;                │
│ ├── src/         │ 2                               │
│ ├── tests/       │ 3  class Program                │
│ └── Program.cs   │ 4  {                            │
│                  │ 5      static void Main()       │
├──────────────────┤ 6      {                        │
│ TERMINAL         │ 7          // Your code         │
│                  │ 8      }                        │
│ $ dotnet run     │ 9  }                            │
│ Hello World!     │                                 │
│ $                │                                 │
└──────────────────┴─────────────────────────────────┘
```

## Features

- Three-pane development workspace.
- Integrated file explorer powered by Ranger.
- Direct file opening from Ranger into Vim.
- Keyboard-driven pane navigation.
- Mouse support.
- Active pane highlighting.
- Persistent project-specific tmux sessions.
- Resume work after disconnecting from SSH.
- Persistent Vim undo history.
- Dedicated directories for swap, backup and undo files.
- Automated dependency installation.
- Backup of existing configuration files.
- Minimal resource requirements.

## Installation

### Requirements

- Linux
- Bash
- Git
- tmux
- Vim
- Ranger

The installer automatically checks for missing dependencies and attempts to install them on APT-based Linux distributions.

### Quick Start

Clone the repository:

```bash
git clone https://github.com/anuragsinghbhandari/terminal-ide.git
cd terminal-ide
```

Run the installer:

```bash
bash install.sh
```

Reload your shell configuration:

```bash
source ~/.bashrc
```

Launch Terminal IDE:

```bash
ide
```

**Note:** The installer replaces existing Vim, tmux and Ranger configuration files. Existing files are backed up under `~/.terminal-ide-backup/`.

## Usage

Open the current directory:

```bash
ide
```

Open a specific project:

```bash
ide ~/projects/my-project
```

Resume an existing workspace:

```bash
ide ~/projects/my-project
```

Each project has a named tmux session. Launching an existing project reconnects to its workspace instead of creating a new one.

## Keyboard Shortcuts

### Workspace Navigation

| Shortcut | Action |
|---|---|
| Alt + H | Move to left pane |
| Alt + J | Move to lower pane |
| Alt + K | Move to upper pane |
| Alt + L | Move to right pane |
| Alt + X | Close workspace |
| Ctrl + B, D | Detach workspace |

### File Explorer

| Shortcut | Action |
|---|---|
| H / Left Arrow | Parent directory |
| L / Right Arrow | Open directory or file |
| J | Move down |
| K | Move up |
| Enter | Open selected file in Vim |

### Editor

| Shortcut | Action |
|---|---|
| jk | Exit insert mode |
| Space + W | Save file |
| Space + Q | Quit Vim |
| Space + X | Save and quit Vim |

Save your files before closing the workspace. Keep Vim running when switching between files through Ranger.

## Remote Development

Terminal IDE is particularly useful for development over SSH.

Connect to your remote machine:

```bash
ssh username@server
```

Navigate to your project:

```bash
cd ~/projects/my-project
ide
```

Detach from the workspace before disconnecting:

```text
Ctrl + B, then D
```

Reconnect later and run `ide` from the same project directory to resume your work.

Your workspace continues running as long as the remote tmux server remains active.

## How It Works

Terminal IDE combines three established Unix tools:

| Tool | Responsibility |
|---|---|
| Vim | Code editing |
| tmux | Workspace and session management |
| Ranger | File navigation |
| Bash | Installation and workspace orchestration |
| Python | Ranger-to-Vim integration |

When a file is selected in Ranger, a custom Python command sends the file path to the Vim pane using tmux.

The launcher manages workspace creation, pane layout, project directories and session restoration.

## Project Structure

```text
terminal-ide/
├── bin/
│   └── ide
├── config/
│   ├── ranger/
│   │   ├── commands.py
│   │   └── rc.conf
│   ├── tmux.conf
│   └── vimrc
├── screenshots/
├── install.sh
└── README.md
```

## Customization

Terminal IDE uses standard configuration files, making it easy to customize without modifying the underlying tools.

| Configuration | Location |
|---|---|
| Vim | ~/.vimrc |
| tmux | ~/.tmux.conf |
| Ranger | ~/.config/ranger/ |
| IDE launcher | ~/.local/bin/ide |

After modifying your tmux configuration, reload it using:

```bash
tmux source-file ~/.tmux.conf
```

## Compatibility

| Distribution | Status |
|---|---|
| Debian 13 | Tested |
| Pop!_OS 24.04 | Tested |
| Ubuntu | Expected to work |
| Fedora | Not tested |
| Arch Linux | Not tested |

Automatic dependency installation currently targets APT-based distributions.

## Why Terminal IDE?

Modern development environments often require substantial memory, graphical interfaces and multiple background processes.

Terminal IDE started as a personal experiment to build a practical development environment on headless Linux machines without relying on a graphical IDE.

The goal is simple: provide an organized coding workspace using tools that are lightweight, reliable, customizable and already familiar to Unix users.

## Roadmap

- [x] Three-pane workspace
- [x] Ranger-to-Vim integration
- [x] Persistent project sessions
- [x] Automated installer
- [x] Configuration backups
- [x] Active pane highlighting
- [ ] Automated uninstaller
- [ ] Configurable pane dimensions
- [ ] Multiple colour themes
- [ ] Fuzzy file searching
- [ ] Git integration
- [ ] Additional Linux distribution support
- [ ] Automated compatibility testing

## Contributing

Contributions, bug reports and feature suggestions are welcome.

If you encounter an issue, please include your Linux distribution, tmux version and relevant error output.

## Author

**Anurag Singh Bhandari**

[GitHub](https://github.com/anuragsinghbhandari)

---

Built with Vim, tmux, Ranger and the Unix philosophy.

