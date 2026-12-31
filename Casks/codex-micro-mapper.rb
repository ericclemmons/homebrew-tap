cask "codex-micro-mapper" do
  version "0.1.8"
  sha256 "7401509ea5d6b39580702064ce984b56882a646a6a65ffe1e4b5a9a8613ec6d9"

  url "https://github.com/ericclemmons/codex-micro-mapper/releases/download/v#{version}/Codex-Micro-Mapper.zip"
  name "Codex Micro Mapper"
  desc "Map Work Louder Codex Micro buttons to macOS keyboard shortcuts"
  homepage "https://github.com/ericclemmons/codex-micro-mapper"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Codex Micro Mapper.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Codex Micro Mapper.app"]
  end

  zap trash: "~/Library/Preferences/dev.eric.codex-micro-mapper.plist"
end
