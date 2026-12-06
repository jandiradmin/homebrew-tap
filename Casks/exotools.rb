cask "exotools" do
  version "0.5.0"
  sha256 "5bf1a0e12b09703f2159c845d02f42fa8aceac447b95f7ed8d7a96d583f88314"

  url "https://github.com/jandiradmin/ExoTools/releases/download/v#{version}/ExoIPtools_#{version}_aarch64.dmg"
  name "ExoIPtools"
  desc "Network tools: ping, LED ping, traceroute, MTR, DNS, whois, port and LAN scan"
  homepage "https://exokey.top/exotools/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :big_sur

  app "ExoIPtools.app"

  uninstall quit: "com.exotools.app"

  zap trash: [
    "~/Library/Application Support/com.exotools.app",
    "~/Library/Caches/com.exotools.app",
    "~/Library/Preferences/com.exotools.app.plist",
    "~/Library/Saved Application State/com.exotools.app.savedState",
    "~/Library/WebKit/com.exotools.app",
  ]

  caveats <<~EOS
    ExoIPtools is not notarized by Apple yet. On the first launch macOS will refuse to open it:
    open System Settings → Privacy & Security and click "Open Anyway" next to ExoIPtools.
    LAN scan asks for Local Network access; allow it to see devices and MAC addresses.
  EOS
end
