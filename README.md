# Homebrew tap for Galley

This Homebrew tap distributes `Galley.app` and the `galley` CLI for [Galley](https://github.com/viktorsmakreckis/galley), a native macOS Markdown editor.

## Requirements

Galley runs on macOS 14 Sonoma or newer on Apple Silicon (`arm64`).

## Install

Install Galley with Homebrew Cask:

```sh
brew install --cask viktorsmakreckis/tap/galley
```

Homebrew installs `Galley.app` in `/Applications` and links the `galley` CLI on your `PATH`.

## Upgrade

Upgrade Galley to the latest release:

```sh
brew upgrade --cask viktorsmakreckis/tap/galley
```

## Uninstall

Remove `Galley.app` and the `galley` CLI:

```sh
brew uninstall --cask viktorsmakreckis/tap/galley
```

To remove app configuration, support files, and preferences, pass `--zap`:

```sh
brew uninstall --cask --zap viktorsmakreckis/tap/galley
```

The `--zap` flag removes `~/.config/galley`, `~/Library/Application Support/Galley`, and `~/Library/Preferences/com.galley.app.plist`.

## Maintenance

Galley's release workflow in [viktorsmakreckis/galley](https://github.com/viktorsmakreckis/galley) updates `Casks/galley.rb` automatically on each release. On `macos-15`, `.github/workflows/lint.yml` runs `ruby -c`, `brew style --cask`, and `brew audit --cask --strict` to validate `Casks/*.rb` files.
