cask "exotools" do
  version "0.13.1"
  sha256 "a231b936f7aedcc5baab361c2ea39d9df6b8f6d21f2a8854f3325a811ba8e184"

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
    LAN scan asks for Local Network access; allow it to see devices and MAC addresses.
  EOS
end
