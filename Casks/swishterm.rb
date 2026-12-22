# Homebrew cask for Swishterm, filled by scripts/release.sh into dist/swishterm.rb (the
# version, the DMG's SHA-256 and its URL). It goes to Swishcore's tap as a pull request
# (docs/RELEASE.md); nothing here publishes it.
cask "swishterm" do
  version "1.0.1"
  sha256 "cbdcd7437d359db92b2df6f05feefe0d01f20d04f99483c09d9786886c993395"

  url "https://swishterm.com/releases/macos/#{version}/Swishterm-#{version}.dmg"
  name "Swishterm"
  desc "SSH, mosh, telnet, serial and local terminal with a synced host list"
  homepage "https://swishterm.com"

  # The app checks a signed manifest and updates itself (G-D10).
  auto_updates true
  depends_on macos: :sonoma

  app "Swishterm.app"

  zap trash: [
    "~/Library/Application Support/Swishterm",
    "~/Library/Caches/Swishterm",
    "~/Library/Logs/Swishterm",
    "~/Library/Preferences/com.swishcore.swishterm.macos.plist",
    "~/Library/Saved Application State/com.swishcore.swishterm.macos.savedState",
  ]
end
