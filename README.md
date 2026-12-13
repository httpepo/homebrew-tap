# Homebrew tap for Lumus

This tap holds the Homebrew cask for [Lumus](https://github.com/httpepo/lumus), a macOS app for designing animated wallpapers.

## Install Lumus

Lumus needs macOS 26 or later on Apple silicon.

```sh
brew install --cask httpepo/tap/lumus
```

The cask installs `Lumus.app` in `/Applications`. It also links `lumusctl`, the Lumus command-line tool, into Homebrew's `bin`, so `lumusctl` runs from any shell.

## Upgrade Lumus

Lumus updates itself. When a new version is out, the home screen shows it under "Novidades" with an "Atualizar" button. Lumus downloads the new version, checks that the same developer signed it and asks to restart. The new version installs when Lumus restarts.

Because the app updates itself, the cask sets `auto_updates true`. Homebrew then upgrades Lumus only when the app in Applications is older than the cask, so it leaves a Lumus that already updated itself alone. To upgrade with Homebrew:

```sh
brew upgrade --cask lumus
```

If the editor is open, Homebrew quits it and opens it again after the upgrade. The desktop animation keeps playing.

## Uninstall Lumus

Quit Lumus before you uninstall it. `brew uninstall` quits only the editor, so the desktop animation and the menu bar icon keep running until you log out.

1. In the Lumus menu bar icon, choose **Quit**.
2. Run `brew uninstall --cask lumus`.

### Remove your wallpapers and settings

`--zap` also ends the desktop agent and the menu bar icon, and it moves these paths to the Trash:

- `~/Library/Application Support/Lumus`, which holds your saved wallpapers and animations
- `~/Library/Caches/local.lumus.app` and `~/Library/HTTPStorages/local.lumus.app`, which hold the network cache of the check for a newer Lumus
- `~/Library/Preferences/local.lumus.app.plist`, which holds the Lumus preferences

To remove them with the app, run this command instead of the one in step 2:

```sh
brew uninstall --zap --cask lumus
```

## Maintain the tap

The workflow `.github/workflows/update-lumus.yml` runs every six hours. It runs `scripts/update-lumus.sh`, which reads the latest release of `httpepo/lumus`, downloads its `Lumus-<version>.dmg`, and writes the new `version` and `sha256` into `Casks/lumus.rb`. When the cask changes, the workflow commits `chore(lumus): update to <version>` and pushes the commit.

To update the cask right after you publish a release, run the workflow by hand:

```sh
gh workflow run update-lumus.yml --repo httpepo/homebrew-tap
```

GitHub turns off scheduled workflows in a public repository after 60 days without commits. To turn the schedule back on, run:

```sh
gh workflow enable update-lumus.yml --repo httpepo/homebrew-tap
```

`scripts/update-lumus.sh` also runs on your Mac. It needs `gh` signed in to GitHub. From the root of a clone of this repository, run the script, then commit and push the change:

```sh
scripts/update-lumus.sh
```

When the script succeeds, it prints the version in the cask. It stops without a change to the cask in these cases:

- The latest tag is not `v<major>.<minor>.<patch>`.
- The latest release is older than the version in the cask.
- The DMG of the version in the cask changed since the cask pinned it.
- The download fails.
- `Casks/lumus.rb` has no `version` or `sha256` line to rewrite.

To replace the DMG of a published release, publish a new patch release instead, because the script refuses a changed DMG.
