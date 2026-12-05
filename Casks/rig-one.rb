cask "rig-one" do
  version "1.44.0"
  sha256 "d9ea6cc8eb92e29e7ce07f39513ded869cc3bf1d7e6b31a6645b1f2c6bbff48e"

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
