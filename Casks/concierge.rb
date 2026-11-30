# frozen_string_literal: true

cask "concierge" do
  arch arm: "arm64", intel: "x64"

  version "0.3.0"
  sha256 arm:   "0000000000000000000000000000000000000000000000000000000000000000",
         intel: "1111111111111111111111111111111111111111111111111111111111111111"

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
