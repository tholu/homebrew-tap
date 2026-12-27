cask "everundo" do
  version "1.1.0,49"
  sha256 "7465a0d63a1d8a370ac2635c9514014a3ef464df5172d77120338859a2e7abd9"

  url "https://updates.everundo.com/builds/#{version.csv.second}/EverUndo-#{version.csv.second}-universal.zip"
  name "EverUndo"
  desc "Version history for Apple Notes, Contacts and Reminders"
  homepage "https://everundo.com/"

  livecheck do
    url "https://updates.everundo.com/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sonoma

  app "EverUndo.app"

  zap trash: [
    "~/Library/Caches/com.everundo.mac",
    "~/Library/HTTPStorages/com.everundo.mac",
    "~/Library/Preferences/com.everundo.mac.plist",
  ]
end
