cask "tickerglass" do
  version "0.7.1"
  sha256 "1b31473dcd9e317b432130db3507dd8b6f5171e78d10e49a23c0d29dbec7e3d0"

  url "https://github.com/YavuzAkbay/TickerGlass/releases/download/v#{version}/TickerGlass_#{version}_aarch64.dmg"
  name "TickerGlass"
  desc "Charts, watchlists and alerts that run on your computer"
  homepage "https://github.com/YavuzAkbay/TickerGlass"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself (signed updater, TickerGlass > Check for Updates).
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "TickerGlass.app"

  uninstall quit: "com.yavuzakbay.tickerglass"

  # `brew uninstall --zap` also deletes your local data: the database (watchlists, alerts,
  # layouts), the automatic backups and the logs.
  zap trash: [
    "~/Library/Application Support/com.yavuzakbay.tickerglass",
    "~/Library/Caches/com.yavuzakbay.tickerglass",
    "~/Library/HTTPStorages/com.yavuzakbay.tickerglass",
    "~/Library/LaunchAgents/TickerGlass.plist",
    "~/Library/Logs/com.yavuzakbay.tickerglass",
    "~/Library/Preferences/com.yavuzakbay.tickerglass.plist",
    "~/Library/Saved Application State/com.yavuzakbay.tickerglass.savedState",
    "~/Library/WebKit/com.yavuzakbay.tickerglass",
  ]
end
