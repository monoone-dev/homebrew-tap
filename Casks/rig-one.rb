cask "rig-one" do
  version "1.42.1"
  sha256 "465cc9c83ab376b4a9a406719c4f9d6e07054dd5c57ba3ae3fa390cc1d2f18f4"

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
