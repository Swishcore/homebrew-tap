# Homebrew cask for Swishterm, filled by scripts/release.sh into dist/swishterm.rb (the
# version, the DMG's SHA-256 and its URL). It goes to Swishcore's tap as a pull request
# (docs/RELEASE.md); nothing here publishes it.
cask "swishterm" do
  version "1.0.0"
  sha256 "80b03478a0c2849ae3d49b78a5e4fd25a2503a3a6afb20df42c164fc80855596"

  url "https://swishterm.com/releases/macos/#{version}/Swishterm-#{version}.dmg"
  name "Swishterm"
  desc "SSH, mosh, telnet, serial and local terminal with a synced host list"
  homepage "https://swishterm.com"

  # The app checks a signed manifest and updates itself (G-D10).
  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Swishterm.app"

  zap trash: [
    "~/Library/Application Support/Swishterm",
    "~/Library/Caches/Swishterm",
    "~/Library/Logs/Swishterm",
    "~/Library/Preferences/com.swishcore.swishterm.macos.plist",
    "~/Library/Saved Application State/com.swishcore.swishterm.macos.savedState",
  ]
end
