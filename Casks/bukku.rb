cask "bukku" do
  version "1.1.0"
  sha256 "4873740d261ae001438ab1d0fae209f2592a02c254bd1de9b2fe8e3ddce5b5b4"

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
