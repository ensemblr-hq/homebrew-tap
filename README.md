# Ensemblr Homebrew tap

Homebrew casks for two macOS apps: [Ensemblr](https://www.ensemblr.dev), which
runs coding agents in isolated git worktrees, and Concierge, which gives Claude
work outside code repositories.

## Install

```sh
brew install --cask ensemblr-hq/tap/ensemblr
brew install --cask ensemblr-hq/tap/concierge
```

Or tap first, then install:

```sh
brew tap ensemblr-hq/tap
brew install --cask ensemblr
brew install --cask concierge
```

Or in a `brew bundle` `Brewfile`:

```ruby
tap "ensemblr-hq/tap"
cask "ensemblr"
cask "concierge"
```

Both apps need macOS Sonoma (14) or newer and come in Apple silicon and Intel
builds. The cask picks the download for your architecture. The two casks don't
depend on each other.

The Ensemblr cask also installs the GitHub CLI (`gh`), which Ensemblr uses to
clone repositories and open pull requests. Homebrew can't sign it in, so run
`gh auth login` yourself. Uninstalling the cask leaves `gh` in place.

## Updating

Both apps update themselves: they check for a new release and install it in
place. The casks are marked `auto_updates true`, so a plain `brew upgrade` skips
a copy whose version already matches the tap's. It still replaces an older one:
`brew upgrade --cask ensemblr` is how an Ensemblr 0.2.6 install moves to 0.3.0.
The apps then keep themselves current without Homebrew.

`--greedy` makes Homebrew check auto-updating casks too, but it still won't
upgrade a copy whose recorded version equals the tap's:

```sh
brew upgrade --cask --greedy ensemblr
brew upgrade --cask --greedy concierge
```

## Uninstall

```sh
brew uninstall --cask ensemblr
brew uninstall --cask concierge
```

This quits the app, stops its background agent and removes the app. Your data
stays. To remove the app's data too, add `--zap`:

```sh
brew uninstall --zap --cask ensemblr
brew uninstall --zap --cask concierge
```

`--zap` never touches your workspace root (`~/Ensemblr` unless you moved it). It
holds your cloned repositories and worktrees, which are your work, not the
app's state. It can't reach Keychain items either, so remove any the apps
stored in Keychain Access. A leftover entry under System Settings › General ›
Login Items & Extensions after `--zap` can be removed there.

## Which builds live here

Stable releases only, from the `v*` tags of
[`ensemblr-hq/ensemblr`](https://github.com/ensemblr-hq/ensemblr/releases).
Pre-releases and the `nightly` tag never bump a cask.

`packaging/tap.sh` in the main repository sets each release's `version` and
`sha256` values when the release is published. Nobody edits them by hand.

## Issues

File them against [`ensemblr-hq/ensemblr`](https://github.com/ensemblr-hq/ensemblr/issues).
