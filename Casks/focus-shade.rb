cask "focus-shade" do
  version "1.0"
  sha256 "49f52bcbd4a38256e081efb7af7a5f53e631433992340f50582b85730f97865b"

  url "https://github.com/TheShadowNinjaGMD/Focus-Shade/releases/download/v#{version}/Focus-Shade-#{version}.zip"
  name "Focus Shade"
  desc "Dims everything on screen except the window you are focused on"
  homepage "https://github.com/TheShadowNinjaGMD/Focus-Shade"

  livecheck do
    url :url
    strategy :github_latest
  end


  app "Focus Shade.app"

  # Not notarised yet: clear the quarantine flag so macOS opens it the first time.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Focus Shade.app"],
                   must_succeed: false
  end

  # Your own data (notes, presets) is deliberately left in place.
  zap trash: [
    "~/Library/Caches/app.bitrig.new.a3d0afec-5669-4f08-b38f-b01dc5666e06",
    "~/Library/Preferences/app.bitrig.new.a3d0afec-5669-4f08-b38f-b01dc5666e06.plist",
    "~/Library/Saved Application State/app.bitrig.new.a3d0afec-5669-4f08-b38f-b01dc5666e06.savedState",
  ]
end
