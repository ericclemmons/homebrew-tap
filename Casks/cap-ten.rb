cask "cap-ten" do
  version "1.0.1"
  sha256 "22aa07b1155f8492415c971b355ba32cb92cd9a63e36e8b001ef60b20d24d69f"

  url "https://github.com/ericclemmons/cap-ten/releases/download/v#{version}/Cap-Ten-Mac.zip"
  name "Cap Ten"
  desc "Unofficial app for running REVIAN RED cap sessions"
  homepage "https://github.com/ericclemmons/cap-ten"

  depends_on macos: :sonoma

  app "Cap Ten.app"

  zap trash: [
    "~/Library/Application Support/CapTen",
    "~/Library/Preferences/com.ericclemmons.capten.plist",
  ]
end
