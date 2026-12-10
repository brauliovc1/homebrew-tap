cask "bonsai" do
  version "0.1.5"
  sha256 "437dd749610da75e7564dcc9330ad9e7f58e64961a1b27e1596d9611addc4978"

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
