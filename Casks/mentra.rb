cask "mentra" do
  version "1.1.0"
  sha256 "4975b489e50eba406a7c11ad5e564e80eb58e44efea017be952e1c7cb0895e7f"

  url "https://github.com/httpepo/mentra/releases/download/v#{version}/Mentra-#{version}.dmg"
  name "Mentra"
  desc "Dynamic Island for the notch"
  homepage "https://github.com/httpepo/mentra"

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
