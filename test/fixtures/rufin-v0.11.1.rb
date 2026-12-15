cask "rufin" do
  arch arm: "arm64", intel: "x86_64"

  on_arm do
    version "0.11.1"
    sha256 "1111111111111111111111111111111111111111111111111111111111111111"
  end
  on_intel do
    version "0.11.1"
    sha256 "2222222222222222222222222222222222222222222222222222222222222222"
  end

  url "https://github.com/rufin-app/rufin/releases/download/v#{version}/Rufin-macos-#{arch}.dmg"
end
