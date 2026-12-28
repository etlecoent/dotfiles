# Dotfiles

Personal configuration files and install scripts for macOS on Apple silicon.

## What's Included

- **Homebrew** - command-line tools and apps, declared in `brew/Brewfile`
- **Git** - global git configuration
- **Ghostty** - terminal
- **Starship** - prompt
- **Zsh** - shell configuration, aliases, functions and plugins
- **SSH** - keys held by the 1Password SSH agent
- **AI agents** - shared instructions and skills for agents
- **Claude Code** - settings and status line

## Installation

The repository can live in any folder. On a new machine, clone it over HTTPS,
because SSH is not set up yet:

```bash
git clone https://github.com/etlecoent/dotfiles.git
cd dotfiles
./install.sh
```

Every installer is safe to re-run. A file already in the way of a link is
renamed to `<name>.backup-<timestamp>`, never overwritten.

### Manual steps

- **1Password:** sign in, then turn on Settings > Developer > Use the SSH agent.
  The `ssh` module waits until the agent answers.
- **GitHub:** once your key is in 1Password and added to GitHub, check it with
  `ssh -T git@github.com`.

### Running single modules

```bash
./install.sh            # every module
./install.sh zsh git    # only these
./git/install.sh        # one module, run directly
```

## Structure

Each tool has its own folder, holding its configuration and, where needed, an
`install.sh` that applies it.

- The root `install.sh` runs the modules in a fixed order, whatever order you
  type them: `brew`, `git`, `ghostty`, `starship`, `zsh`, `claude`,
  `ssh`.
- Modules check for the tools they need, and tell you to run `brew` first if one
  is missing.
- Configuration is symlinked into your home folder, so edits there change the
  files in this repository.
- `lib/common.sh` holds the helpers the installers share.
- `ai/` has no installer. It holds what is common to all agents, and each
  agent's module links what it needs from it.

```
dotfiles/
├── install.sh              # Runs the module installers
├── lib/
│   └── common.sh           # Shared helpers: log, die, link_file, require
├── brew/
│   ├── Brewfile            # Tools and apps
│   └── install.sh          # Installs Homebrew, installs and upgrades packages
├── git/
│   ├── gitconfig
│   └── install.sh
├── ghostty/
│   ├── config.ghostty
│   └── install.sh
├── starship/
│   ├── starship.toml
│   └── install.sh
├── zsh/
│   ├── zprofile            # Login shells: PATH
│   ├── zshrc               # Interactive shells: loads the files below
│   ├── history.zsh
│   ├── completion.zsh
│   ├── navigation.zsh
│   ├── aliases.zsh
│   ├── functions.zsh
│   ├── .zsh_plugins.txt    # Plugins loaded by antidote
│   ├── ORDER.md            # Order in which zsh reads its startup files
│   └── install.sh
├── ai/
│   ├── AGENTS.md           # Instructions for all agents
│   └── skills/
│       └── conventional-commit/
│           └── SKILL.md
├── claude/
│   ├── CLAUDE.md           # Imports ai/AGENTS.md
│   ├── settings.json
│   ├── statusline.sh
│   └── install.sh
└── ssh/
    ├── config
    └── install.sh
```

### Links

| Module   | Link                       | Points to                |
| -------- | -------------------------- | ------------------------ |
| git      | `~/.gitconfig`             | `git/gitconfig`          |
| ghostty  | `~/.config/ghostty/config.ghostty` | `ghostty/config.ghostty` |
| starship | `~/.config/starship.toml`  | `starship/starship.toml` |
| zsh      | `~/.zprofile`              | `zsh/zprofile`           |
| zsh      | `~/.zshrc`                 | `zsh/zshrc`              |
| claude   | `~/.agents/AGENTS.md`      | `ai/AGENTS.md`           |
| claude   | `~/.claude/skills`         | `ai/skills/`             |
| claude   | `~/.claude/CLAUDE.md`      | `claude/CLAUDE.md`       |
| claude   | `~/.claude/settings.json`  | `claude/settings.json`   |
| claude   | `~/.claude/statusline.sh`  | `claude/statusline.sh`   |
| ssh      | `~/.ssh/config`            | `ssh/config`             |
| ssh      | `~/.1password/agent.sock`  | 1Password's agent socket |
