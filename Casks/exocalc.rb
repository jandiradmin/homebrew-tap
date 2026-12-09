cask "exocalc" do
  version "1.4.0"
  sha256 "b52c0cb012b76239f18cf50c8046448bff3ef8003f9e86a4f5f6452ee9703f2b"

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
