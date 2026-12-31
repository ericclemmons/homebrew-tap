cask "autopair" do
  version "2.0.7"
  sha256 "c1f4231ae0c139732b210828508597bf22e66ef166fc0707208d4e533e1b67bf"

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
