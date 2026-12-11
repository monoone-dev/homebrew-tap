cask "rig-one" do
  version "1.52.2"
  sha256 "0cd4abcf1e4e9a5edcfd4e1b747c09fac7e0e391de92341be07d1e8db7a2bbeb"

  url "https://github.com/monoone-dev/rig-one-landing-page/releases/download/v#{version}/RigOne_#{version}_aarch64.dmg"
  name "RigOne"
  desc "Control room for coding agents"
  homepage "https://rig-one.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "RigOne.app"
end
