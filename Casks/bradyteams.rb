cask "bradyteams" do
  version "1.0.15"
  sha256 "ed9a9343c4ba50059add040d289561bf46833db4a61cddd64baccdfacd1c4ba2"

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
