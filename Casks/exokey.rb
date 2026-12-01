cask "exokey" do
  version "0.3.0"
  sha256 "7a8675af3500d430b2e4cc15dd0a016cae656eb432f6b0d79ec54c70294d2027"

  url "https://github.com/jandiradmin/ExoKey/releases/download/v#{version}/ExoKey-#{version}.zip"
  name "ExoKey"
  desc "Keyboard layout auto-switcher (EN/UK/RU) with local AI autocomplete"
  homepage "https://exokey.top/"

  livecheck do
    url :url
    strategy :github_releases
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "ExoKey.app"

  uninstall quit: "app.exokey.ExoKey"

  zap trash: [
    "~/Library/Application Support/ExoKey",
    "~/Library/Preferences/app.exokey.ExoKey.plist",
  ]

  caveats <<~EOS
    ExoKey is not notarized by Apple yet. On the first launch macOS will refuse to open it:
    open System Settings → Privacy & Security and click "Open Anyway" next to ExoKey.
    Then allow ExoKey in System Settings → Privacy & Security → Accessibility and Input Monitoring.
  EOS
end
