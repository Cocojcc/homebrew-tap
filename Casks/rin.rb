cask "rin" do
  version "0.6.7"
  sha256 "21ad367e6fc2922ff9a5365d0585fe65ad8d051a276b9b0f94ce7068fd68d6e7"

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
