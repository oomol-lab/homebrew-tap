cask "closeup" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.7"
  sha256 arm:   "40ef499c2bdd002c4c1d186ccf8aab2c6ffe6d5f9a575ea12d81ce6bc4edca82",
         intel: "aa6757d4aaf1d2e00cb93f70752b89a0a648593d2c6bb8fab67d084c06bd1e7e"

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
