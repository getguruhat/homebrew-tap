cask "copyvista" do
  version "1.0.0"
  sha256 "de3bd9c44c5d688758fe79e7d1f329b2616be5d2b6b4cf04477d373bc05dc586"

  url "https://github.com/getguruhat/copyvista-macos/releases/download/v#{version}/CopyVista-#{version}-Installer.dmg"
  name "CopyVista"
  desc "Screenshot tool that names files by what is in them"
  homepage "https://guruhat.com/apps/copyvista/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "CopyVista.app"

  uninstall quit: "com.guruhat.CopyVista"

  # Saved screenshots are yours and stay where they are.
  zap trash: [
    "~/Library/Application Support/CopyVista",
    "~/Library/Caches/com.guruhat.CopyVista",
    "~/Library/HTTPStorages/com.guruhat.CopyVista",
    "~/Library/Preferences/com.guruhat.CopyVista.plist",
  ]

  caveats <<~EOS
    #{token} is not notarized by Apple. If macOS blocks the first launch, open
    System Settings > Privacy & Security and click "Open Anyway".

    To give Claude Code its MCP tools:
      claude mcp add --scope user copyvista -- #{appdir}/CopyVista.app/Contents/MacOS/CopyVista --mcp
  EOS
end
