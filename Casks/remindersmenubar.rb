cask "remindersmenubar" do
  version "Major_release"
  sha256 "0a0fdfea0216086a29a7b293912ddf1891a24fcafbeb894bb5b920c90debe0f8"

  url "https://github.com/TheShadowNinjaGMD/remindersmenubar/releases/download/v#{version}/Reminders.MenuBar.zip"
  name "Reminders MenuBar"
  desc "Shows and edits Apple Reminders from the menu bar"
  homepage "https://github.com/TheShadowNinjaGMD/remindersmenubar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :tahoe"
  conflicts_with cask: "reminders-menubar"

  app "Reminders MenuBar.app"

  # Not notarised yet: clear the quarantine flag so macOS opens it the first time.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Reminders MenuBar.app"],
                   must_succeed: false
  end

  # Your own data (notes, presets) is deliberately left in place.
  zap trash: [
    "~/Library/Caches/com.anaypatro.remindersmenubar",
    "~/Library/Preferences/com.anaypatro.remindersmenubar.plist",
    "~/Library/Saved Application State/com.anaypatro.remindersmenubar.savedState",
  ]
end
