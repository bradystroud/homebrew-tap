cask "bradyteams" do
  version "1.0.8"
  sha256 "a72d11f29b08549da951f46239b4623885a03da6c1cd3dbfce27183876be17f1"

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
