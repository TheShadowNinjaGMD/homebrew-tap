cask "macclicker" do
  version "1.0"
  sha256 "4eccd5b48143ec0986c8ea0edb28b2b401e4afa6e47c732b6602d6bb9ceef07e"

  url "https://github.com/TheShadowNinjaGMD/MacClicker/releases/download/v#{version}/MacClicker-#{version}.zip"
  name "MacClicker"
  desc "Auto-clicker and key repeater with presets and global hotkeys"
  homepage "https://github.com/TheShadowNinjaGMD/MacClicker"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :tahoe"

  app "MacClicker.app"

  # Not notarised yet: clear the quarantine flag so macOS opens it the first time.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/MacClicker.app"],
                   must_succeed: false
  end

  # Your own data (notes, presets) is deliberately left in place.
  zap trash: [
    "~/Library/Caches/app.bitrig.new.112ca00c-909b-4e01-8ce6-94101b0ef1ec",
    "~/Library/Preferences/app.bitrig.new.112ca00c-909b-4e01-8ce6-94101b0ef1ec.plist",
    "~/Library/Saved Application State/app.bitrig.new.112ca00c-909b-4e01-8ce6-94101b0ef1ec.savedState",
  ]
end
