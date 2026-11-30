# frozen_string_literal: true

cask "ensemblr" do
  arch arm: "arm64", intel: "x64"

  version "0.3.0"
  sha256 arm:   "427eb865b256f23f51544ac49da3588f184c477769a7fcd9f0767f4e6d2bc537",
         intel: "4c8a60a8b48e596cac3130fa7c68ecade0b77c3d7ca954a371976979586683ca"

  url "https://github.com/ensemblr-hq/ensemblr/releases/download/v#{version}/Ensemblr-#{version}-#{arch}.dmg"
  name "Ensemblr"
  desc "Orchestrator for multi-agent coding workflows in isolated git worktrees"
  homepage "https://www.ensemblr.dev/"

  livecheck do
    url :url
    regex(/^v(\d+(?:\.\d+)+)$/i)
  end

  auto_updates true
  # Ensemblr shells out to `gh` to clone, list branches and open or merge pull
  # requests. Homebrew can install it but cannot sign it in: `gh auth login`
  # stays the user's step. The workspace root (`~/Ensemblr`) holds the user's
  # repositories and is deliberately absent from `zap`.
  depends_on formula: "gh"
  depends_on macos: :sonoma

  app "Ensemblr.app"

  uninstall launchctl: "dev.ensemblr.app.daemon",
            quit:      "dev.ensemblr.app"

  zap trash: [
    "~/.config/ensemblr",
    "~/Library/Application Support/dev.ensemblr.app",
    "~/Library/Application Support/Ensemblr",
    "~/Library/Caches/dev.ensemblr.app",
    "~/Library/Caches/dev.ensemblr.app.ShipIt",
    "~/Library/HTTPStorages/dev.ensemblr.app",
    "~/Library/Preferences/dev.ensemblr.app.plist",
    "~/Library/Saved Application State/dev.ensemblr.app.savedState",
  ]
end
