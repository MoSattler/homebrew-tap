# The release workflow of MoSattler/ipabs (.github/workflows/release.yml)
# writes this cask into MoSattler/homebrew-tap for every release, with the
# version and checksum filled in. Change it there, not in the tap.
cask "ipabs" do
  version "0.14.2"
  sha256 "2a8c464a499775d5f660e6c2dad6193f2d573f16f42a7133bb46d41a322eb850"

  url "https://github.com/MoSattler/ipabs/releases/download/v#{version}/macos-arm64-ipabs.dmg"
  name "ipabs"
  desc "Menu-bar app that syncs music, audiobooks and podcasts to classic iPods"
  homepage "https://github.com/MoSattler/ipabs"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  # ffmpeg converts music; the libraries are the ones libgpod writes the
  # iPod's database with.
  depends_on formula: %w[ffmpeg gdk-pixbuf glib libplist libxml2]
  depends_on macos: :sonoma

  app "ipabs.app"

  zap trash: [
    "~/Library/Application Support/ipabs",
    "~/Library/Caches/ipabs",
    "~/Library/Logs/ipabs",
    "~/Library/Preferences/com.mosattler.ipabs.plist",
  ]
end
