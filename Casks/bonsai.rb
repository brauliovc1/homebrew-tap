cask "bonsai" do
  version "0.1.2"
  sha256 "090075cfa884abd8053cfba32e2cb6ce913fd2372b8faa585dcc65886f50d689"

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
