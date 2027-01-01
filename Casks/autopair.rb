cask "autopair" do
  version "2.0.15"
  sha256 "6feb362cf60728ac7a9a6ae033012261fdc3c80727ded8c9e4d08dfbf37c233f"

  url "https://github.com/ericclemmons/autopair/releases/download/v#{version}/AutoPair.zip"
  name "AutoPair"
  desc "Hand off Bluetooth devices using display or connected-hardware triggers"
  homepage "https://github.com/ericclemmons/autopair"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "AutoPair.app"
  binary "#{appdir}/AutoPair.app/Contents/MacOS/AutoPair", target: "autopair"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/AutoPair.app"]
  end
end
