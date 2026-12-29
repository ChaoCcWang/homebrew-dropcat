cask "dropcat" do
  version "0.1.23"
  sha256 "6255c0ef22c1cbac80361035ccfa5e53bc2e63dcbb5a4ccd0619f735f4568565"

  url "https://github.com/ChaoCcWang/DropCat/releases/download/v#{version}/DropCat-#{version}-macOS-universal.dmg"
  name "抛猫"
  name "DropCat"
  desc "LAN end-to-end encrypted chat, file transfer, and group desktop app"
  homepage "https://github.com/ChaoCcWang/DropCat"

  depends_on macos: :ventura

  app "DropCat.app"

  zap trash: [
    "~/Library/Application Support/DropCat",
    "~/Library/Logs/DropCat",
    "~/Library/Preferences/com.dropcat.desktop.plist",
  ]
end
