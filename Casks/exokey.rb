cask "exokey" do
  version "1.1.0"
  sha256 "efae62e1aabc391fb511efed3df25fd176cce20ec31bda141ef833798925e56b"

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
    Allow ExoKey in System Settings → Privacy & Security → Accessibility
    (macOS 27.3 and later: System & App Protection Override) and Input Monitoring.
    After an update from 0.3 macOS asks for these permissions once more.
  EOS
end
