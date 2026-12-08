cask "bonsai" do
  version "0.1.0"
  sha256 "e056da789c4d3785f031f22314cc6bf4eb1226d65ce8940089dec9ea6ce18658"

  url "https://github.com/brauliovc1/bonsai/releases/download/v#{version}/Bonsai-#{version}.dmg"
  name "Bonsai"
  desc "Menu-bar app that frees the disk space dev tools leave behind, safely"
  homepage "https://github.com/brauliovc1/bonsai"

  depends_on macos: :sonoma

  app "Bonsai.app"

  uninstall quit: "io.github.brauliovc1.bonsai"

  zap trash: [
    "~/Library/Application Support/Bonsai",
    "~/Library/Preferences/io.github.brauliovc1.bonsai.plist",
  ]
end
