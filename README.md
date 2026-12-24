# Homebrew tap

This tap holds the Homebrew casks for two macOS apps:

- [Lumus](https://github.com/httpepo/lumus), an app for designing animated wallpapers.
- [Mentra](https://github.com/httpepo/mentra), which turns the notch into a Dynamic Island.

## Lumus

### Install Lumus

Lumus needs macOS 26 or later on Apple silicon.

```sh
brew install --cask httpepo/tap/lumus
```

The cask installs `Lumus.app` in `/Applications`. It also links `lumusctl`, the Lumus command-line tool, into Homebrew's `bin`, so `lumusctl` runs from any shell.

### Upgrade Lumus

Lumus updates itself. When a new version is out, the home screen shows it under "Novidades" with an "Atualizar" button. Lumus downloads the new version, checks that the same developer signed it and asks to restart. The new version installs when Lumus restarts.

Because the app updates itself, the cask sets `auto_updates true`. Homebrew then upgrades Lumus only when the app in Applications is older than the cask, so it leaves a Lumus that already updated itself alone. To upgrade with Homebrew:

```sh
brew upgrade --cask lumus
```

If the editor is open, Homebrew quits it and opens it again after the upgrade. The desktop animation keeps playing.

### Uninstall Lumus

Quit Lumus before you uninstall it. `brew uninstall` quits only the editor, so the desktop animation and the menu bar icon keep running until you log out.

1. In the Lumus menu bar icon, choose **Quit**.
2. Run `brew uninstall --cask lumus`.

#### Remove your wallpapers and settings

`--zap` also ends the desktop agent and the menu bar icon, and it moves these paths to the Trash:

- `~/Library/Application Support/Lumus`, which holds your saved wallpapers and animations
- `~/Library/Caches/local.lumus.app` and `~/Library/HTTPStorages/local.lumus.app`, which hold the network cache of the check for a newer Lumus
- `~/Library/Preferences/local.lumus.app.plist`, which holds the Lumus preferences

To remove them with the app, run this command instead of the one in step 2:

```sh
brew uninstall --zap --cask lumus
```

## Mentra

### Install Mentra

Mentra needs macOS 15 or later, on Apple silicon or Intel.

```sh
brew install --cask httpepo/tap/mentra
```

The cask installs `Mentra.app` in `/Applications`.

### Upgrade Mentra

Mentra updates itself. When a new version is out, its menu bar menu shows an item such as **Update to Mentra 1.5.0…**, which opens **Settings > About**. Mentra downloads the new version there, checks that the same developer signed it, and installs it when you click **Restart Now**.

Because the app updates itself, the cask sets `auto_updates true`. Homebrew then upgrades Mentra only when the app in Applications is older than the cask, so it leaves a Mentra that already updated itself alone. Mentra 1.3.0 and earlier cannot update themselves. To upgrade with Homebrew:

```sh
brew upgrade --cask mentra
```

If Mentra is running, Homebrew quits it and opens it again after the upgrade.

### Uninstall Mentra

1. In Mentra's settings, under **Agents**, turn off **Claude Code**. Otherwise Claude Code keeps running Mentra's hook after Mentra is gone.
2. Under **Face Unlock**, choose **Forget Face and Password…** to delete your saved password and face from the keychain. Homebrew cannot remove keychain items.
3. Run `brew uninstall --cask mentra`. Homebrew quits Mentra first.

#### Remove your settings

`--zap` also moves these paths to the Trash:

- `~/Library/Application Support/Mentra`, which holds Mentra's Claude Code hook and the events it hands to Mentra
- `~/Library/Caches/app.mentra.Mentra`, which holds the last weather forecast and the motion artwork found for each album
- `~/Library/HTTPStorages/app.mentra.Mentra`, which holds the cookies and other HTTP state of the weather, lyrics and artwork requests
- `~/Library/Preferences/app.mentra.Mentra.plist`, which holds Mentra's settings

To remove them with the app, run this command instead of the one in step 3:

```sh
brew uninstall --zap --cask mentra
```

`--zap` keeps `~/.claude/settings.json.mentra-backup`, the copy of Claude Code's settings from before Mentra first changed them.

## Maintain the tap

The workflow `.github/workflows/update-casks.yml` runs every six hours. For each cask in `Casks`, it runs `scripts/update-cask.sh <cask>`. The script reads the latest release of the GitHub repository in the cask's `url`, downloads its disk image, and writes the new `version` and `sha256` into the cask. For each cask that changes, the workflow commits `chore(<cask>): update to <version>`. It then pushes the commits. A cask that fails to update fails the run, after the other casks are updated.

To update the casks right after you publish a release, run the workflow by hand:

```sh
gh workflow run update-casks.yml --repo httpepo/homebrew-tap
```

GitHub turns off scheduled workflows in a public repository after 60 days without commits. To turn the schedule back on, run:

```sh
gh workflow enable update-casks.yml --repo httpepo/homebrew-tap
```

`scripts/update-cask.sh` also runs on your Mac. It needs `gh` signed in to GitHub. From the root of a clone of this repository, run the script with the name of a cask, then commit and push the change:

```sh
scripts/update-cask.sh mentra
```

When the script succeeds, it prints the version in the cask. It stops without a change to the cask in these cases:

- The latest tag is not `v<major>.<minor>.<patch>`.
- The latest release is older than the version in the cask.
- The DMG of the version in the cask changed since the cask pinned it.
- The download fails.
- The cask's `url` is not a GitHub release download, or the cask has no `version` or `sha256` line to rewrite.

To replace the DMG of a published release, publish a new patch release instead, because the script refuses a changed DMG.

To add a cask, put it in `Casks` with a `url` that downloads from the GitHub releases of its repository, as `Casks/mentra.rb` does. The workflow picks it up at its next run.
