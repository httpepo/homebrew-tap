cask "lumus" do
  version "2.4.0"
  sha256 "9b5db0027e4f117f217df12776271c9d767d3218c1dd1c1cbe9a9ea84ee15dbd"

  url "https://github.com/httpepo/lumus/releases/download/v#{version}/Lumus-#{version}.dmg"
  name "Lumus"
  desc "Animated wallpaper editor"
  homepage "https://github.com/httpepo/lumus"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Lumus.app"
  binary "#{appdir}/Lumus.app/Contents/MacOS/lumusctl"

  uninstall quit: "local.lumus.app"

  zap launchctl: [
        "local.lumus.agent",
        "local.lumus.menu",
      ],
      trash:     [
        "~/Library/Application Support/Lumus",
        "~/Library/Caches/local.lumus.app",
        "~/Library/HTTPStorages/local.lumus.app",
        "~/Library/Preferences/local.lumus.app.plist",
      ]
end
