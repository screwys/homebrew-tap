cask "rufin@nightly" do
  version "0.22.0.36"
  sha256 "3af062fc80a387481c225907fe973bba7f0facd4def7611f11905b78d846d86d"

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
