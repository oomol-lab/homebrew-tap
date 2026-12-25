cask "lockime" do
  arch arm: "arm64", intel: "x86_64"

  version "1.7.3"
  sha256 arm:   "da1bacb66f42ba3a362ce53335fd83ceef40860d20932ab266534ccbff8412a6",
         intel: "c5a2144566d73c1d78be8bb0fc9e4595fd8d5b943c4d187b32027d8acdee58e0"

  url "https://github.com/oomol-lab/LockIME/releases/download/v#{version}/LockIME-#{version}-#{arch}.zip"
  name "LockIME"
  desc "Menu-bar app that locks the keyboard input source"
  homepage "https://github.com/oomol-lab/LockIME"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "LockIME.app"

  uninstall quit: "com.oomol.LockIME"

  zap trash: [
    "~/Library/Application Support/LockIME",
    "~/Library/Caches/com.oomol.LockIME",
    "~/Library/HTTPStorages/com.oomol.LockIME",
    "~/Library/Preferences/com.oomol.LockIME.plist",
  ]
end
