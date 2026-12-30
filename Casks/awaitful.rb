cask "awaitful" do
  version "0.1.4"
  sha256 "6f1a58cbf0d7cab71ba8ac7bbf0d8fa0f963162fc71728d7c0fad9cf2d3d9a59"

  url "https://github.com/Awaitful/awaitful/releases/download/macos-v#{version}/Awaitful-#{version}.zip",
      verified: "github.com/Awaitful/awaitful/"
  name "Awaitful"
  desc "Shows a sponsored line while your AI agent thinks, and pays you a share"
  homepage "https://awaitful.com/"

  livecheck do
    url "https://awaitful.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Awaitful.app"

  uninstall quit: "com.awaitful.macos"

  zap trash: [
        "~/.awaitful/macos",
        "~/Library/Application Support/Awaitful",
        "~/Library/Caches/com.awaitful.macos",
        "~/Library/HTTPStorages/com.awaitful.macos",
        "~/Library/Preferences/com.awaitful.macos.plist",
      ],
      rmdir: "~/.awaitful"

  caveats <<~EOS
    Awaitful adds hooks to your AI agents' settings. Before brew uninstall, take
    them back out with Uninstall Awaitful in Awaitful's Settings, under General,
    or by running this in Terminal:
      #{appdir}/Awaitful.app/Contents/MacOS/Awaitful --uninstall
  EOS
end
