# Homebrew tap for Strongroom

[Strongroom](https://github.com/IstvanCsVarga/strongroom) is a desktop app for Azure Key Vault.

```sh
brew install --cask istvancsvarga/tap/strongroom
```

It is not signed with a certificate from Apple yet. macOS refuses to open it the first time, and Homebrew tells you what to do.

Strongroom tells you about new versions and can install them itself, so `brew upgrade` leaves it alone. To let Homebrew do it: `brew upgrade --cask --greedy istvancsvarga/tap/strongroom`

Questions and problems belong in [Strongroom's own repository](https://github.com/IstvanCsVarga/strongroom/issues).
