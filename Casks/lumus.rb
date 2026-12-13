cask "lumus" do
  version "2.1.0"
  sha256 "aae4471525c8bbae95e6c5a97be37a021b319e0b1b088824073f05232cd51cd3"

  url "https://github.com/httpepo/lumus/releases/download/v#{version}/Lumus-#{version}.dmg"
  name "Lumus"
  desc "Animated wallpaper editor"
  homepage "https://github.com/httpepo/lumus"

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
