cask "codex-micro-mapper" do
  version "0.1.9"
  sha256 "962763df498c4c35eb1e062db8ca6b675dbef155d4f7d649d2fa3908f0c040b8"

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
