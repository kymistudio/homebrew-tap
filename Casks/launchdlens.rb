cask "launchdlens" do
  version "0.1.0"
  sha256 "9c4e8dab26dc6e6478388439391efc4dc2a648dea9a15eceeb38f0706ad2ddf7"

  url "https://github.com/kymistudio/launchdlens/releases/download/v#{version}/LaunchdLens-#{version}.dmg"
  name "LaunchdLens"
  desc "Menu bar monitor that shows which of your LaunchAgents are failing"
  homepage "https://github.com/kymistudio/launchdlens"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "LaunchdLens.app"

  uninstall quit: "io.github.kyoangel.launchdlens"

  zap trash: [
    "~/Library/Application Support/LaunchdLens",
    "~/Library/Preferences/io.github.kyoangel.launchdlens.plist",
  ]
end
