cask "lumus" do
  version "2.3.1"
  sha256 "5517cc70bcb98e589f504c318557ff557ce02a039b71b44e5c0550a6a6d6a7c1"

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
