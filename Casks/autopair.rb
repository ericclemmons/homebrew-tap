cask "autopair" do
  version "2.0.19"
  sha256 "1b845c1aba959cd30e89c5e3ae82a0fc7d410e6bb687d679c418c63c876ac872"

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
