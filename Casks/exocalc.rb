cask "exocalc" do
  version "1.3.3"
  sha256 "7a8d535d6af384360ee092d526544f5826f5710f4b16a1e7a4572daa2fa723e6"

  url "https://git.exokey.top/yan/ExoCalc/releases/download/v#{version}/ExoCalc-macOS.zip"
  name "ExoCalc"
  desc "Notepad calculator with currencies, crypto, units and plain words"
  homepage "https://git.exokey.top/yan/ExoCalc"

  livecheck do
    url :url
    strategy :git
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
