# homebrew-tap

homebrew cask tap for [glidify](https://glidify.de).

## install

```bash
brew tap qupe/tap
brew trust qupe/tap
brew install --cask --no-quarantine glidify
```

if macos gatekeeper blocks the first launch (the app is ad-hoc signed) and you installed without `--no-quarantine`:

```bash
xattr -cr /Applications/Glidify.app
```

glidify also checks for updates in-app (ed25519-signed github releases).

## update / uninstall

```bash
brew upgrade --cask glidify
brew uninstall --cask glidify
```
