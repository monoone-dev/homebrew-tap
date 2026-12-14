cask "rig-one" do
  version "1.55.0"
  sha256 "07b1a3dc0c5d669f1b3cc8e425d5a20fb07c2e3ef04a2c434dbbdec00fb7f8c8"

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
