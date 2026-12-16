cask "rufin@nightly" do
  version "0.22.0.25"
  sha256 "48e9d4336a2f02f3cfbf4a1eb0f01530769e0c03fc1577587cdd66d12a47cf18"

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
