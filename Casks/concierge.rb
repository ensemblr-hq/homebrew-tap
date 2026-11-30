# frozen_string_literal: true

cask "concierge" do
  arch arm: "arm64", intel: "x64"

  version "0.3.0"
  sha256 arm:   "6c3190fba9a7d42c90509fe459c6c73e1a63d0a79e904ea49d63a062dea6b7bc",
         intel: "27f7087f365b16e8a074af86fe2274d1db89c8c8f08aeec6178cfb7ac30edcd2"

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
