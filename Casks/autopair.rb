cask "autopair" do
  version "2.0.9"
  sha256 "48b4f3e17dc09e17d33b025a882fadba1c9f1965b665ab4cfa0e2150070d6728"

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
