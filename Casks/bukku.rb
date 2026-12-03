cask "bukku" do
  version "1.3.0"
  sha256 "2787284e2a561d709cec333036adc778aaaee960e14affb58ca9ec3fdd757542"

  url "https://aleksgorbenko.dev/apps/bukku/download/v#{version}/Bukku-#{version}.dmg"
  name "Bukku"
  desc "Launcher for browser tabs, bookmarks and history"
  homepage "https://aleksgorbenko.dev/apps/bukku/"

  livecheck do
    url "https://aleksgorbenko.dev/apps/bukku/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Bukku.app"

  zap trash: [
    "~/Library/Application Support/dev.aleksgorbenko.Bukku",
    "~/Library/Caches/dev.aleksgorbenko.Bukku",
    "~/Library/HTTPStorages/dev.aleksgorbenko.Bukku",
    "~/Library/Preferences/dev.aleksgorbenko.Bukku.plist",
  ]
end
