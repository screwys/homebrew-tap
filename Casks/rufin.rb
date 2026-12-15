cask "rufin" do
  arch arm: "arm64", intel: "x86_64"

  on_arm do
    version "0.22.0"
    sha256 "32c1965755f7b492ce94799b3a6d72f0e2584a6c9838ef020baed3662249ad7e"
  end
  on_intel do
    version "0.21.0"
    sha256 "a5a809ec1a105d057a61f8bbb77a362e987a2d439594b8b5f272e9c8c41d4e65"
  end

  url "https://github.com/rufin-app/rufin/releases/download/v#{version}/Rufin-macos-#{arch}.dmg"
  name "Rufin"
  desc "GTK music client for Jellyfin, Subsonic, Navidrome, and local libraries"
  homepage "https://github.com/rufin-app/rufin"

  depends_on macos: :sequoia

  app "Rufin.app"

  zap trash: [
    "~/Library/Application Support/app.rufin.rufin",
    "~/Library/Application Support/io.github.screwys.Rufin",
    "~/Library/Caches/app.rufin.rufin",
    "~/Library/Caches/io.github.screwys.Rufin",
    "~/Library/Saved Application State/app.rufin.rufin.savedState",
    "~/Library/Saved Application State/io.github.screwys.Rufin.savedState",
  ]
end
