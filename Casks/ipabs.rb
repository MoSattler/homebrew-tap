# The release workflow of MoSattler/ipabs (.github/workflows/release.yml)
# writes this cask into MoSattler/homebrew-tap for every release, with the
# version and checksum filled in. Change it there, not in the tap.
cask "ipabs" do
  version "0.10.0"
  sha256 "62796af2cc757f651a68c29a8b3a950beba737868d089f79e6d13ab965e56b96"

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
