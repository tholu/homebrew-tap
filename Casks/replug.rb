cask "replug" do
  version "0.1.0,15"
  sha256 "b0e1f0e4dd2d71a7ce45470f15d4b0cb7ec37993b3ac02b884fc04957a541f6d"

  url "https://updates.getreplug.com/Replug-#{version.csv.second}.zip"
  name "Replug"
  desc "Reconnect supported USB devices from the menu bar"
  homepage "https://getreplug.com/"

  livecheck do
    url "https://updates.getreplug.com/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Replug.app"

  zap trash: [
    "~/Library/Caches/dev.tholu.Replug",
    "~/Library/HTTPStorages/dev.tholu.Replug",
    "~/Library/Preferences/dev.tholu.Replug.plist",
  ]
end
