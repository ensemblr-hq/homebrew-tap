# frozen_string_literal: true

cask "ensemblr" do
  arch arm: "arm64", intel: "x64"

  version "0.3.0"
  sha256 arm:   "0000000000000000000000000000000000000000000000000000000000000000",
         intel: "1111111111111111111111111111111111111111111111111111111111111111"

  url "https://github.com/ensemblr-hq/ensemblr/releases/download/v#{version}/Ensemblr-#{version}-#{arch}.dmg"
  name "Ensemblr"
  desc "Orchestrator for multi-agent coding workflows in isolated git worktrees"
  homepage "https://www.ensemblr.dev/"

  livecheck do
    url :url
    regex(/^v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"] || release["prerelease"]

        match = release["tag_name"]&.match(regex)
        next if match.blank?

        match[1]
      end
    end
  end

  auto_updates true
  # Ensemblr shells out to `gh` to clone, list branches and open or merge pull
  # requests. Homebrew can install it but cannot sign it in: `gh auth login`
  # stays the user's step. The workspace root (`~/Ensemblr`) holds the user's
  # repositories and is deliberately absent from `zap`.
  depends_on formula: "gh"
  depends_on macos: ">= :sonoma"

  app "Ensemblr.app"

  uninstall launchctl:  "dev.ensemblr.app.daemon",
            quit:       "dev.ensemblr.app",
            login_item: "Ensemblr"

  zap trash: [
    "~/.config/ensemblr",
    "~/.local/share/ensemblr",
    "~/Library/Application Support/Ensemblr",
    "~/Library/Caches/dev.ensemblr.app",
    "~/Library/HTTPStorages/dev.ensemblr.app",
    "~/Library/Logs/Ensemblr",
    "~/Library/Preferences/dev.ensemblr.app.plist",
    "~/Library/Saved Application State/dev.ensemblr.app.savedState",
  ]
end
