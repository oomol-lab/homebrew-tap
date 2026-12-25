cask "closeup" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.6"
  sha256 arm:   "68617c294942b5b8a1098712439b5d8b6cdbbb7e68ede6480bb6960cb6e81a68",
         intel: "c006a7f2beba6e17e7ef78256b35e357e98aa275b50a0461681135953b1ed3ed"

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
