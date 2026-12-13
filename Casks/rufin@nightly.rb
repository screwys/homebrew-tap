cask "rufin@nightly" do
  version "0.21.0.391"
  sha256 "e9f918e4a3a2c63a2647037d5a81be997e8771db8aa096e61d78a0802a55b4f5"

  url "https://github.com/rufin-app/rufin-nightly/releases/download/v#{version}/Rufin.Nightly-macos-arm64.dmg"
  name "Rufin (Nightly)"
  desc "GTK music client for Jellyfin, Subsonic, Navidrome, and local libraries"
  homepage "https://github.com/rufin-app/rufin"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Rufin.Nightly.app"

  zap trash: [
    "~/Library/Application Support/app.rufin.rufin.Nightly",
    "~/Library/Caches/app.rufin.rufin.Nightly",
    "~/Library/Saved Application State/app.rufin.rufin.Nightly.savedState",
  ]
end
