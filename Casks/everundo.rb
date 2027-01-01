cask "everundo" do
  version "1.2.0,51"
  sha256 "b1d1439bfcfe3438c0dad9b838e88fe641534d5a949d3a6e798f3b91a0026b6c"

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
