cask "sshtermaq" do
  arch arm: "arm64", intel: "x64"

  version "1.2.0"
  sha256 arm:   "dafda44590571db0193a33e75cf9a7f7b4718de844596872445b49e33c27d14c",
         intel: "49b8ceb7f9cf0939c0f5ff193cdcd400666ae9b5543ad84321abed7a4cd5f5bf"

  url "https://github.com/f1resh/sshtermaq/releases/download/#{version}/SSHTermaq-#{version}-mac-#{arch}.dmg"
  name "SSHTermaq"
  desc "PuTTY-compatible SSH client with tabs, split panes and an SFTP file manager"
  homepage "https://f1resh.github.io/sshtermaq/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "SSHTermaq.app"

  zap trash: [
    "~/Library/Application Support/SSHTermaq",
    "~/Library/Logs/SSHTermaq",
    "~/Library/Preferences/io.github.f1resh.sshtermaq.plist",
    "~/Library/Saved Application State/io.github.f1resh.sshtermaq.savedState",
  ]
end
