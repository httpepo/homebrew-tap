cask "lumus" do
  version "2.3.0"
  sha256 "699a9c33753bf7901ba61b01ae8418971e29645b03327c45450957a73c39c5f9"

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
