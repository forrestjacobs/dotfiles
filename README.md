# Forrest's dotfiles

This repository contains [chezmoi](https://www.chezmoi.io/)-managed dotfiles for my Mac & Linux development environments. It adds [config files](./home) and [scripts](./home/bin). It supports [fish](https://fishshell.com/), [bash](https://www.gnu.org/software/bash/), and [zsh](https://www.zsh.org/) via [a chezmoi template](./home/.chezmoitemplates/shellrc).

## Setup

[Install chezmoi](https://www.chezmoi.io/install/), then run:

```bash
chezmoi init --apply forrestjacobs
```

If chezmoi isn't packaged for your system, run:

```bash
sh -c "$(curl -fsLS https://get.chezmoi.io/lb)" -- init --apply forrestjacobs
```

### Dev containers

#### VS Code

In `settings.json`, set `dotfiles.repository` to `forrestjacobs/dotfiles`.

#### GitHub Codespace

In the [Codespaces settings page](https://github.com/settings/codespaces), check *Automatically install dotfiles* and select *forrestjacobs/dotfiles*.
