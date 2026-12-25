cask "closeup" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.8"
  sha256 arm:   "4ad6c566d9224a60ca1d0ff121d67cd5a8789457c107826011b1204b41ca5d4d",
         intel: "469f30e3e8858853e5a44ea74e97ecd6d2392aa12fbc781b82e516c6e7d7c989"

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
