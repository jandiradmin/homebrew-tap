cask "exotools" do
  version "0.2.3"
  sha256 "5048a50985c8b0019855c3ed14c80b7ee11dc3c3d179157e3a883dd968d150e8"

  url "https://github.com/jandiradmin/ExoTools/releases/download/v#{version}/ExoTools_#{version}_aarch64.dmg"
  name "ExoTools"
  desc "Network tools: ping, traceroute, MTR, DNS, whois, port and LAN scan"
  homepage "https://exokey.top/exotools/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :big_sur

  app "ExoTools.app"

  uninstall quit: "com.exotools.app"

  zap trash: [
    "~/Library/Application Support/com.exotools.app",
    "~/Library/Caches/com.exotools.app",
    "~/Library/Preferences/com.exotools.app.plist",
    "~/Library/Saved Application State/com.exotools.app.savedState",
    "~/Library/WebKit/com.exotools.app",
  ]

  caveats <<~EOS
    ExoTools is not notarized by Apple yet. On the first launch macOS will refuse to open it:
    open System Settings → Privacy & Security and click "Open Anyway" next to ExoTools.
    LAN scan asks for Local Network access; allow it to see devices and MAC addresses.
  EOS
end
