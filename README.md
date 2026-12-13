# AppLab Homebrew tap

Homebrew casks for AppLab tools.

## Passgate

[Passgate](https://github.com/applab-nl/passgate) is a Touch ID gated command-line client for Proton Pass. It is unofficial and not affiliated with Proton AG.

```sh
brew install --cask applab-nl/tap/passgate
pgate status
pgate login
```

The cask installs `Passgate.app` into `/Applications` and registers its background agent. It installs `pgate` into `/usr/local/bin`, owned by root, so it asks for your password. `pgate` deliberately does not go into Homebrew's own `bin`: that folder is writable by your user, so any process running as you could replace `pgate` there.

Requirements: macOS 13 or later, Apple silicon, Touch ID.

To uninstall, log out first: logging out revokes the session and deletes the Secure Enclave key, and it needs the installed daemon. Then remove the cask:

```sh
pgate logout
brew uninstall --cask --zap passgate   # --zap also deletes ~/Library/Application Support/Passgate
```

Plain `brew uninstall` (and `brew upgrade`) keeps you logged in. Your Proton Pass data itself is never touched.
