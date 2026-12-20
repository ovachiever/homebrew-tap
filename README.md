# ovachiever/homebrew-tap

Official Homebrew tap for **[Holy Ghostty](https://github.com/ovachiever/holy-ghostty)** and **[agent-do](https://github.com/ovachiever/agent-do)**.

## Install Holy Ghostty + `agent-do` (macOS)

One command installs `Holy Ghostty.app`, `tmux`, and full `agent-do` (all 105 tools with prebuilt universal `manna-core`, zero Rust compiler required):

```bash
brew install --cask ovachiever/tap/holy-ghostty
"$(brew --prefix agent-do)/libexec/install.sh" --lazy-browsers --register-hooks
```

## Install `agent-do` CLI Only (macOS & Linux)

```bash
brew install ovachiever/tap/agent-do
"$(brew --prefix agent-do)/libexec/install.sh" --lazy-browsers --register-hooks
```

## Upgrade

```bash
brew update
brew upgrade --cask ovachiever/tap/holy-ghostty
brew upgrade ovachiever/tap/agent-do
```
