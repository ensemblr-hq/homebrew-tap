# frozen_string_literal: true

cask "concierge" do
  arch arm: "arm64", intel: "x64"

  version "0.3.8"
  sha256 arm:   "8967288709855af1c7af1745561b4b1a0422432d4f0fd100cac37bd2a957e052",
         intel: "401d655f935a0159a85d610ae1192ddef50e0439361d698fed13aa4c32e75b9f"

  url "https://github.com/ensemblr-hq/ensemblr/releases/download/v#{version}/EnsemblrConcierge-#{version}-#{arch}.dmg"
  name "Concierge"
  desc "Gives Claude work outside code repositories"
  homepage "https://www.ensemblr.dev/"

  livecheck do
    url :url
    regex(/^v(\d+(?:\.\d+)+)$/i)
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Concierge.app"

  uninstall launchctl: "dev.ensemblr.concierge.daemon",
            quit:      "dev.ensemblr.concierge"

  zap trash: [
    "~/Library/Application Support/Concierge",
    "~/Library/Caches/dev.ensemblr.concierge",
    "~/Library/HTTPStorages/dev.ensemblr.concierge",
    "~/Library/Logs/Concierge",
    "~/Library/Preferences/dev.ensemblr.concierge.plist",
    "~/Library/Saved Application State/dev.ensemblr.concierge.savedState",
  ]
end
