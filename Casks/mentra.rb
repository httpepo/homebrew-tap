cask "mentra" do
  version "1.4.0"
  sha256 "45f32f9d683d2dd9c1a21d4480a0df78f9f2aa1a9d307f5817bc54600abdd192"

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
