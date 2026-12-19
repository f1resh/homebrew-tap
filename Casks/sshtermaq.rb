cask "sshtermaq" do
  arch arm: "arm64", intel: "x64"

  version "1.3.0"
  sha256 arm:   "7cab84986b4d12c0f063b0d74bc36421f0a885359ee6c7b14534f66af4780267",
         intel: "56dcd0c12585116086f14b7f990c9a90a17a2877578633441f98cc7b6b9be99b"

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
