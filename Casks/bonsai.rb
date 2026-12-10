cask "bonsai" do
  version "0.1.4"
  sha256 "3d468d9ce65acda0e06f68709ca2481108a0194f39dd7f597252c55fa2ea89bc"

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
