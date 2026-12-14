cask "orca-cursor-sdk" do
  version "1.4.309-r3"
  sha256 "b17f8c6c67c481df3fc021dfcf0336f364cae4c3283385dcba692ad3fa73e7c5"

  url "https://github.com/buxuku/orca-cursor-sdk/releases/download/v#{version}/orca-cursor-sdk-macos-arm64.dmg"
  name "Orca (Cursor SDK)"
  desc "Orca IDE for parallel agentic development with a Cursor SDK chat provider"
  homepage "https://github.com/buxuku/orca-cursor-sdk"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: ["orca", "orca@rc"]
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Orca.app"
  # Expose the bundled CLI on PATH, as the upstream orca cask does.
  binary "#{appdir}/Orca.app/Contents/Resources/bin/orca"

  # The app is ad hoc signed and not notarized, so Gatekeeper would refuse to open it.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Orca.app"]
  end

  zap trash: [
    "~/.orca",
    "~/Library/Application Support/Orca",
    "~/Library/Caches/com.stablyai.orca",
    "~/Library/Caches/com.stablyai.orca.ShipIt",
    "~/Library/HTTPStorages/com.stablyai.orca",
    "~/Library/Preferences/com.stablyai.orca.plist",
    "~/Library/Saved Application State/com.stablyai.orca.savedState",
  ]
end
