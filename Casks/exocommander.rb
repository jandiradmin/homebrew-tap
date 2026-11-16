cask "exocommander" do
  version "0.9.0"
  sha256 "e87b0c1bc3196739ab5ab248deb51772395d8ece9a5edcae53cae5e1f364ee1c"

  url "https://git.exokey.top/yan/ExoCommander-releases/releases/download/v#{version}/ExoCommander-#{version}.zip"
  name "ExoCommander"
  desc "Two-panel file manager in the spirit of Far Manager and Total Commander"
  homepage "https://exocommander.top/"

  livecheck do
    url :url
    strategy :git
  end

  depends_on macos: :ventura

  app "ExoCommander.app"

  zap trash: [
    "~/Library/Preferences/com.exo.ExoCommander.plist",
    "~/Library/Saved Application State/com.exo.ExoCommander.savedState",
  ]

  caveats <<~EOS
    ExoCommander is not notarized by Apple yet. On the first launch macOS will refuse to open it:
    open System Settings → Privacy & Security and click "Open Anyway" next to ExoCommander.
  EOS
end
