cask "swifttorrent" do
  version "0.0.1"
  sha256 "acecfa0d0fe6e0b6c93490979640ec0eb4ad6d3af6dd39a653ffaf3b749c062c"

  url "https://github.com/khulegu/SwiftTorrent/releases/download/v#{version}/SwiftTorrent.dmg",
      verified: "github.com/khulegu/SwiftTorrent/"
  name "SwiftTorrent"
  desc "Torrent client modelled on qBittorrent"
  homepage "https://swifttorrent.khulegu.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "SwiftTorrent.app"

  uninstall quit: "com.khulegu.swifttorrent"

  zap trash: [
    "~/Library/Application Support/SwiftTorrent",
    "~/Library/Caches/com.khulegu.swifttorrent",
    "~/Library/HTTPStorages/com.khulegu.swifttorrent",
    "~/Library/Preferences/com.khulegu.swifttorrent.plist",
    "~/Library/Saved Application State/com.khulegu.swifttorrent.savedState",
  ]
end
