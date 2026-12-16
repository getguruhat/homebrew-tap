cask "cleanoverride" do
  version "0.2.0"
  sha256 "ae681c0a44f99211ca05ba7694e8171d86b573ec38982a5877edf2f0c27d31b5"

  url "https://github.com/getguruhat/CleanOverride/releases/download/v#{version}/CleanOverride-#{version}-Installer.dmg"
  name "CleanOverride"
  desc "Hide the System & App Protection Override Live Activity and menu bar icon"
  homepage "https://guruhat.com/apps/cleanoverride/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "CleanOverride.app"
  binary "#{appdir}/CleanOverride.app/Contents/MacOS/cleanoverride"

  uninstall launchctl: "io.cleanoverride.agent",
            quit:      "io.cleanoverride.app"

  zap trash: [
    "~/Library/LaunchAgents/io.cleanoverride.agent.plist",
    "~/Library/Preferences/io.cleanoverride.app.plist",
  ]

  caveats <<~EOS
    CleanOverride is not notarized by Apple. If macOS blocks the first launch, open
    System Settings > Privacy & Security and click "Open Anyway".

    Start hiding with:  cleanoverride enable
    Restore with:       cleanoverride disable
    Help: https://guruhat.com/apps/cleanoverride/
  EOS
end
