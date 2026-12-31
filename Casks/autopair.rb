cask "autopair" do
  version "2.0.4"
  sha256 "efc735bf2722f110e4c0eb7f480e79b66da8b6bdb0f1284dd29f75349fc4bdcb"

  url "https://github.com/ericclemmons/autopair/releases/download/v#{version}/AutoPair.zip"
  name "AutoPair"
  desc "Hand off Bluetooth devices using display or connected-hardware triggers"
  homepage "https://github.com/ericclemmons/autopair"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "AutoPair.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/AutoPair.app"]
  end
end
