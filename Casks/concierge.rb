# frozen_string_literal: true

cask "concierge" do
  arch arm: "arm64", intel: "x64"

  version "0.3.1"
  sha256 arm:   "462ffc8d5a6d8c1bb049176a4e749b6f8326e7a826b7e9d8d885db22033ab1c2",
         intel: "7f6786a836f160edde9d9332a29dad90766b0a534e5169d794d6b85c2974b741"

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
