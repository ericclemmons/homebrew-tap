cask "autopair" do
  version "2.0.11"
  sha256 "52393920b8eb558846c9ec1c85596395ea2a43eb5dbc080c60e83e8b232f5c2f"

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
