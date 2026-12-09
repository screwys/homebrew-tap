cask "rufin@nightly" do
  version "0.21.0.209"
  sha256 "0755fb0f09fd65a6c3266627fbe2e5ee5d2c22b3a4cc3ae4236b4c8e3df31f51"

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
