# tholu/tap

Install either app on macOS Sonoma 14 or later. Both downloads run natively on Apple silicon and Intel Macs.

### [EverUndo](https://everundo.com/)

Keep a local version history of Apple Notes, Contacts and Reminders.

```sh
brew install --cask tholu/tap/everundo
```

### [Replug](https://getreplug.com/) (public beta)

Reconnect supported USB devices from the menu bar.

```sh
brew install --cask tholu/tap/replug
```

## Updates

Both casks follow the same releases as the in-app updaters. Each release pins a specific build and its SHA-256 checksum. To include self-updating apps in Homebrew upgrades, run the command for the app you installed.

```sh
brew update
brew upgrade --cask --greedy tholu/tap/everundo
brew upgrade --cask --greedy tholu/tap/replug
```

Uninstalling EverUndo leaves your backup archives in place, including when using `--zap`.

## Retired formulae

The [last snapshot of the old tap](https://github.com/tholu/homebrew-tap/tree/8f4f0157c0a98010e31b6e9b077538c9dd4816cc) preserves all five formulae and their original documentation for reference. They are no longer maintained.

If your Brewfile references `tholu/tap`, check for these entries before your next setup.

| Retired formula | What to check |
| --- | --- |
| `tholu/tap/arpwatch` | The old recipe used an FTP source. No direct replacement has been verified. |
| `tholu/tap/finch` | This built the terminal client from Pidgin 2.11.0. No direct replacement has been verified. |
| `tholu/tap/mariadb` | The Apple Silicon workaround targeted MariaDB 10.5.8. Check the database upgrade path before moving to [Homebrew’s MariaDB](https://formulae.brew.sh/formula/mariadb). |
| `tholu/tap/openssl` | This supplied OpenSSL 1.0.2t. Check application compatibility before switching to [OpenSSL 3](https://formulae.brew.sh/formula/openssl@3). |
| `tholu/tap/subversion18` | This supplied Subversion 1.8.16 with an optional Unicode path patch. Check whether you still need that patch before switching to [Homebrew’s Subversion](https://formulae.brew.sh/formula/subversion). |
