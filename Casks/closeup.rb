cask "closeup" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.5"
  sha256 arm:   "e333a56b9e9e5e23fa45374357ebf75954c7f4c9ffae3268e44535819ea8e07a",
         intel: "52906b8eec4d381cce6bafb9730e283009bf5ee3694f622833595700cf25e71a"

  url "https://github.com/oomol-lab/CloseUp/releases/download/v#{version}/CloseUp-#{version}-#{arch}.zip"
  name "CloseUp"
  desc "Menu-bar app that adds window controls to Mission Control"
  homepage "https://github.com/oomol-lab/CloseUp"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "CloseUp.app"

  uninstall quit: "com.oomol.CloseUp"

  zap trash: [
    "~/Library/Application Support/CloseUp",
    "~/Library/Caches/com.oomol.CloseUp",
    "~/Library/HTTPStorages/com.oomol.CloseUp",
    "~/Library/Preferences/com.oomol.CloseUp.plist",
  ]
end
