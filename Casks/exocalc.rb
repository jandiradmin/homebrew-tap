cask "exocalc" do
  version "1.5.11"
  sha256 "9cccbf313531ad72404c49b014fc512ab69c18a7e21cf588d4d2c863a6ae1c0e"

  url "https://github.com/jandiradmin/ExoCalc/releases/download/v#{version}/ExoCalc-macOS.zip"
  name "ExoCalc"
  desc "Notepad calculator with currencies, crypto, units and plain words"
  homepage "https://github.com/jandiradmin/ExoCalc"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "ExoCalc.app"

  uninstall quit: "com.jandiradmin.exocalc"

  zap trash: [
    "~/Library/Application Support/ExoCalc",
    "~/Library/Preferences/com.jandiradmin.exocalc.plist",
  ]

end
