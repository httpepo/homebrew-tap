cask "mentra" do
  version "1.4.1"
  sha256 "7c32ac79bef9ba10e4486b6ca1fa275301ba5727437c5b76a381e91f081401c8"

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
