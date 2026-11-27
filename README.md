# Homebrew tap

Homebrew casks for apps made by Chocovainilla Labs.

## Install

```bash
brew install --cask avolabsmx/tap/tidix
```

After the first install, `brew upgrade --cask tidix` and `brew uninstall --cask tidix` work with the short name.

## Casks

| Cask | App | Website |
|---|---|---|
| `tidix` | Tidix, a system monitor for macOS | [tidix.app](https://tidix.app/) |

## Updates

Tidix updates itself, so the cask sets `auto_updates true` and `brew upgrade` skips it unless you pass `--greedy`.

The Tidix release script (`release.sh --publish` in the `tidix-macapp` repository) updates `version` and `sha256` in `Casks/tidix.rb` after each release. Do not edit those two lines by hand.
