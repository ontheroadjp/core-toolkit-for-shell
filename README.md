# core-toolkit-for-shell

A collection of lightweight shell utilities for everyday terminal workflows.

## Features

| Tool | Description |
|------|-------------|
| [backup](./backup/) | Quick file/directory backup and restore via tar.gz |
| [dirmarks](./dirmarks/) | Bookmark directories and jump between them instantly |
| [shell-stash](./shell-stash/) | Temporary stash space for files and directories |

## Installation

`backup` and `shell-stash` are standalone scripts. `dirmarks` must be sourced because it uses `cd` internally.

### backup / shell-stash

Make the scripts executable and add them to your `PATH`:

```zsh
chmod +x /path/to/core-toolkit-for-shell/backup/backup.sh
chmod +x /path/to/core-toolkit-for-shell/shell-stash/shell-stash.sh
```

### dirmarks

Source `dirmarks.fnc` in your `~/.zshrc` (or `~/.bashrc`):

```zsh
source /path/to/core-toolkit-for-shell/dirmarks/dirmarks.fnc
```

Then reload your shell:

```zsh
source ~/.zshrc
```

## Usage

| Tool | Example | Details |
|------|---------|---------|
| backup | `backup.sh bk <file>` | [backup/README.md](./backup/README.md) |
| dirmarks | `mm` to mark the current directory, `m` to jump back | [dirmarks/README.md](./dirmarks/README.md) |
| shell-stash | `shell-stash.sh <file>` to stash, `shell-stash.sh p <file>` to pop | [shell-stash/README.md](./shell-stash/README.md) |

To preview the documentation site locally:

```zsh
npm ci
npm run docs:dev
```

## Design Principles

- Each tool lives in its own directory as a single file and does not depend on the other tools.
- `dirmarks` is a sourced function file because it changes the current directory of the calling shell. `backup` and `shell-stash` do not need that, so they are standalone scripts.
- `dirmarks` and `shell-stash` keep their data under `~/.local/share/`, and an environment variable can override each location.

## Requirements

- **zsh** or **bash**
- **fzf** — required by `dirmarks` (`marks` command) and `shell-stash` (interactive pop)
