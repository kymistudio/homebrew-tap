cask "memlens" do
  version "0.1.1"
  sha256 "ab15567bf1d749d069bdf288738874a77fb1a983d777b2808373991c9fea4183"

  url "https://github.com/kyoangel/memlens/releases/download/v#{version}/MemLens-#{version}.dmg"
  name "MemLens"
  desc "Menu bar memory pressure monitor for people running local AI models"
  homepage "https://github.com/kyoangel/memlens"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MemLens.app"

  uninstall quit: "io.github.kyoangel.memlens"

  zap trash: "~/Library/Preferences/io.github.kyoangel.memlens.plist"
end
