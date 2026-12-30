cask "everundo" do
  version "1.1.1,50"
  sha256 "0ae09799ce385585cb9a9a11003137b83b3e49596bed3eb9dff48ac0a6e2fb8d"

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
