cask "autopair" do
  version "2.0.18"
  sha256 "6405c9b7f398cecbb3a6f9feefad6b2aaa401040a1d8f524f00ae61fa6cf1f8c"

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
