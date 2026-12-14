cask "exocalc" do
  version "1.5.5"
  sha256 "c3c213d019fc178c2dee6bfd3708665a6a59a0abd226948249d4823da2778c2d"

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
