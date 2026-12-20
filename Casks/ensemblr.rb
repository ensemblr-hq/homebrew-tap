# frozen_string_literal: true

cask "ensemblr" do
  arch arm: "arm64", intel: "x64"

  version "0.3.3"
  sha256 arm:   "b133f686ac897f7d80d4522e7ca111da44bce9f14e9960fed93b9543ea7e0cdd",
         intel: "4895bdd63c85d81bd7cdc575a26290c7f7439b338debd65332e9d70567cf2035"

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
