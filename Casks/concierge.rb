# frozen_string_literal: true

cask "concierge" do
  arch arm: "arm64", intel: "x64"

  version "0.3.4"
  sha256 arm:   "e01cc92de1186bd75464ab5ae2f0312161d36ae0e3b22c31c425131749ef8ce8",
         intel: "0f0fd0ecc684fbe0b90afdd940fe3c388b6cf17ddd01bc8aa045b2f3756c06d4"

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
