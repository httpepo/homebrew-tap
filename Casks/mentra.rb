cask "mentra" do
  version "1.8.2"
  sha256 "ef3168572209669181273d0c4390738eb6dbe6d46c5db0b279ddd09039d1381e"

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
