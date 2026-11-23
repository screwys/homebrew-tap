cask "rufin" do
  arch arm: "arm64", intel: "x86_64"

  version "0.20.0"
  sha256 arm:   "08cfce4cfb0d8d5fe4fc16084a7bf1f981e700778ba3d39ee49aec86f9f4ddb7",
         intel: "23d5d6b010d47b7531a0d88f4e89a1406604fa187ad9383cada34f00ab0e5c66"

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
