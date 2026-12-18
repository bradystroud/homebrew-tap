cask "bradyteams" do
  version "1.0.12"
  sha256 "07e11f78ca5a8256284da643f843f5547d403e9686317d2484ceac76d63b39cb"

  url "https://github.com/bradystroud/BradyTeams/releases/download/v#{version}/bradyteams-#{version}-macos-arm64.zip"
  name "BradyTeams"
  desc "Native Microsoft Teams client"
  homepage "https://github.com/bradystroud/BradyTeams"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "BradyTeams.app"

  zap trash: [
    "~/Library/Caches/dev.stroud.bradyteams",
    "~/Library/HTTPStorages/dev.stroud.bradyteams",
    "~/Library/Preferences/dev.stroud.bradyteams.plist",
    "~/Library/WebKit/dev.stroud.bradyteams",
  ]
end
