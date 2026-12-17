cask "rig-one" do
  version "1.62.0"
  sha256 "e0da8fb86f2cb6fa3b5464d13d7c69a1cad26157bedd48a12cc45fa9e02ef347"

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
