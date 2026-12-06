cask "exocalc" do
  version "1.3.4"
  sha256 "f12712131276840956c050c617e554abd9522d91368c3101c8f2377181932c30"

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

  caveats <<~EOS
    ExoCalc is not notarized by Apple yet. On the first launch macOS will refuse to open it:
    open System Settings → Privacy & Security and click "Open Anyway" next to ExoCalc.
  EOS
end
