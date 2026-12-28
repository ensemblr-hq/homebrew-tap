# frozen_string_literal: true

cask "ensemblr" do
  arch arm: "arm64", intel: "x64"

  version "0.3.5"
  sha256 arm:   "a41f0d69f4592e67eb3eb51b4003705bf3ecb3a0be159ed6e5172326fcf8782e",
         intel: "cb568d7a17dde7c44321fffdb827a3074d07c28d2c8575d405876852066ca218"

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
