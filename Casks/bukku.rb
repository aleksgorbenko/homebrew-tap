cask "bukku" do
  version "1.2.0"
  sha256 "1b275c3c78021d957f8ad5678be410c3e2d4d58e2a924ecf8b25aaa97f9e5cf0"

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
