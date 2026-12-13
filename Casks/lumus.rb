cask "lumus" do
  version "2.2.0"
  sha256 "36e5563ee73d3e21ef7c0b2b244951656fcd6504ba98b8eb025610d8eedb10e8"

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
