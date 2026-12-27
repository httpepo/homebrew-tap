cask "mentra" do
  version "1.6.2"
  sha256 "a96052e8b8aa88ecb2524e35094a5f93f5b9a46dbc5a7bb2497c97341eb21920"

  url "https://github.com/httpepo/mentra/releases/download/v#{version}/Mentra-#{version}.dmg"
  name "Mentra"
  desc "Dynamic Island for the notch"
  homepage "https://github.com/httpepo/mentra"

  auto_updates true
  depends_on macos: :sequoia

  app "Mentra.app"

  uninstall quit: "app.mentra.Mentra"

  zap trash: [
    "~/Library/Application Support/Mentra",
    "~/Library/Caches/app.mentra.Mentra",
    "~/Library/HTTPStorages/app.mentra.Mentra",
    "~/Library/Preferences/app.mentra.Mentra.plist",
  ]
end
