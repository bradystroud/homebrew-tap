cask "bradyteams" do
  version "1.0.9"
  sha256 "55c1814761631f31fe5d9f82d848735d4d74fa7e0c2b6a55cec09d2f334a701f"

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
