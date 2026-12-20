cask "bradyteams" do
  version "1.0.14"
  sha256 "ac69b607a3c4e3d3fd20490c63c68f2a10e989318398e28645f40fa3b461d373"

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
