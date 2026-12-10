cask "rufin@nightly" do
  version "0.21.0.257"
  sha256 "86a6a24496cafdb60d9c9d5ea6313c99db725b3095128db3a8b0e26b0e896c90"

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
