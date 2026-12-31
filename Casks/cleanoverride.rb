cask "cleanoverride" do
  version "0.3.0"
  sha256 "bb0bd3c7e10c86c7938c1ea3325fe01d49e2458cb2c29daebe130ab792a000b7"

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

    To hide the menu bar icon, run "cleanoverride grant" and add CleanOverride under
    System Settings > Privacy & Security > System & App Protection Override.
    Help: https://guruhat.com/apps/cleanoverride/
  EOS
end
