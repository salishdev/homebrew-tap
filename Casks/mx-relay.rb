cask "mx-relay" do
  version "0.3.0"
  sha256 "43cc75ba133d2ed67bbdb597ae96811db224ae9e9f22ab771b22ba720e8dead4"

  url "https://github.com/salishdev/mx-relay/releases/download/v#{version}/MX-Relay-notarized.zip"
  name "MX Relay"
  desc "MX Master gestures and reversed wheel scrolling over Universal Control"
  homepage "https://github.com/salishdev/mx-relay"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "MX Relay.app"

  uninstall quit: "local.mxrelay.receiver"

  zap trash: "~/Library/Preferences/local.mxrelay.receiver.plist"
end
