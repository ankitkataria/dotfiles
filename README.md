# Dotfiles (macOS)

Settings for AeroSpace, SketchyBar, Ghostty, herdr and Claude Code. The Linux/i3 setup is on `master`.

| Command | What it does |
|---|---|
| `./dot backup` | Copy live settings into the repo, commit and push |
| `./dot restore` | Put the repo's settings in place, saving replaced files in `~/.dotfiles-backup` |
| `./dot status` | Show what differs, changing nothing |

## New Mac

```
git clone -b macos git@github.com:ankitkataria/dotfiles.git
cd dotfiles
./dot restore
```

Then follow the steps it prints. Apps are listed in `Brewfile` and are never installed automatically.

## Secret scan

[gitleaks](https://github.com/gitleaks/gitleaks) checks every commit and push, and blocks it if it finds a secret or isn't installed. `./dot restore` turns the hooks on; to do it by hand, run `git config core.hooksPath .githooks`. If a secret ever reaches GitHub, revoke it: deleting it is not enough.

## Good to know

- `home/` mirrors `$HOME`. To back up another file, add its path to `FILES` in `dot`.
- `home/.zshrc` holds only the essentials. `dot` never reads, installs or commits it; update it by hand.
- From `~/.claude/settings.json`, only `theme` and `statusLine` are backed up, and restore merges them in.
- `backup` stops if a file looks like it contains a password or token. This is a simple pattern check, so still look before adding new files.
