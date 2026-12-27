cask "cap-ten" do
  version "1.0.0"
  sha256 "c52902eb4b98405da8151723f5142beb612032dd59bff685a061789010fa4551"

  url "https://github.com/ericclemmons/cap-ten/releases/download/v#{version}/Cap-Ten-Mac.zip"
  name "Cap Ten"
  desc "Unofficial app for running REVIAN RED cap sessions"
  homepage "https://github.com/ericclemmons/cap-ten"

  depends_on macos: ">= :sonoma"

  app "Cap Ten.app"

  zap trash: [
    "~/Library/Application Support/CapTen",
    "~/Library/Preferences/com.ericclemmons.capten.plist",
  ]
end
