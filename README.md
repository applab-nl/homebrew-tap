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

Uninstall with `brew uninstall --cask passgate`. Add `--zap` to also delete Passgate's local data in `~/Library/Application Support/Passgate`. Your Proton Pass data itself is not touched.
