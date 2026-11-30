# The release workflow of MoSattler/ipabs (.github/workflows/release.yml)
# writes this cask into MoSattler/homebrew-tap for every release, with the
# version and checksum filled in. Change it there, not in the tap.
cask "ipabs" do
  version "0.6.1"
  sha256 "52ce688a8acdf08da0238ff2c3598acd75495d6993f95ab45e4d0cdeec9e98e8"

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

  # 0.6.1 is signed ad hoc only, and macOS won't open a quarantined copy of it.
  # Later releases are notarized, and the workflow writes this cask without
  # these lines.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/ipabs.app"]
  end

  zap trash: [
    "~/Library/Application Support/ipabs",
    "~/Library/Caches/ipabs",
    "~/Library/Logs/ipabs",
    "~/Library/Preferences/com.mosattler.ipabs.plist",
  ]

  caveats <<~EOS
    ipabs 0.6.1 is not code-signed. This cask removes the quarantine flag from
    the app so that macOS opens it, which skips the Gatekeeper check.
  EOS
end
