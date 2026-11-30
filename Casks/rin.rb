cask "rin" do
  version "0.6.8"
  sha256 "8b3b68661a7282a8fb3df244635a1c278d8e1813f7fc71c48ea0ceb88547e13a"

  url "https://github.com/Cocojcc/Rin/releases/download/v#{version}/Rin-#{version}.dmg"
  name "Rin"
  desc "Menu bar system monitor"
  homepage "https://github.com/Cocojcc/Rin"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Rin.app"

  uninstall quit: "com.zoro.rin"

  zap trash: [
    "~/Library/Application Support/Rin",
    "~/Library/Caches/com.zoro.rin",
    "~/Library/HTTPStorages/com.zoro.rin",
    "~/Library/HTTPStorages/com.zoro.rin.binarycookies",
    "~/Library/Preferences/com.zoro.rin.plist",
  ]
end
