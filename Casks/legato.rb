cask "legato" do
  version "0.1.3,20261201"
  sha256 "f22f47228ea8cc143b5240d4270906edaacea131530b356ccd185f5d0fd75f24"

  url "https://downloads.legato.tv/mac/Legato-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Legato"
  desc "IPTV player for your own Xtream or M3U provider"
  homepage "https://legato.tv/"

  livecheck do
    skip "The tap is updated with each release"
  end

  depends_on macos: :ventura

  app "Legato.app"

  zap trash: [
    "~/Library/Application Support/tv.legato.app",
    "~/Library/Caches/tv.legato.app",
    "~/Library/Preferences/tv.legato.app.plist",
    "~/Library/WebKit/tv.legato.app",
  ]
end
