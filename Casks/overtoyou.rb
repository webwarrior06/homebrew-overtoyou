cask "overtoyou" do
  version "1.4.1"
  sha256 "2951cdf830f1cfa9141c3a25f37b2ffbc2a82eaa12d5ecce8a89741ebfa4a7bb"

  url "https://github.com/webwarrior06/overtoyou-releases/releases/download/v#{version}/OverToYou-#{version}.dmg"
  name "Over to You"
  desc "Hand the steps your coding agent cannot do to your phone"
  homepage "https://github.com/webwarrior06/overtoyou-releases"

  depends_on macos: ">= :sonoma"

  app "OverToYou.app"
  binary "#{appdir}/OverToYou.app/Contents/Helpers/overtoyou"

  uninstall quit: [
    "com.nutiverse.overtoyou.host",
    "com.nutiverse.loopmein.host",
  ]

  zap trash: [
    "~/Library/Application Support/OverToYou",
    "~/Library/Application Support/Google/Chrome/NativeMessagingHosts/com.nutiverse.overtoyou.json",
    "~/Library/Preferences/com.nutiverse.overtoyou.host.plist",
  ]

  caveats <<~EOS
    Open Over to You from Applications once; it lives in the menu bar.

    Register Over to You with your coding agents (Claude Code, Codex, Cursor):
      overtoyou install

    For browser steps, add the Over to You Chrome extension from the
    Chrome Web Store, then click "Set up Chrome" in the Over to You menu
    (or run: overtoyou install-chrome).
  EOS
end
