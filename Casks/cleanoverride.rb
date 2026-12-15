cask "cleanoverride" do
  version "0.1.0"
  sha256 "d659173214b961333ebfd87fb2370959a006e3f144ec08bd08fc6e1d62372d49"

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
