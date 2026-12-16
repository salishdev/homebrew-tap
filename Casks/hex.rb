# frozen_string_literal: true

cask "hex" do
  version "0.9.1"
  sha256 "5a7d5667faba8e051c1c78faa1a9beeec20595a04257cb63fd7d0f65bf5ab729"

  url "https://github.com/salishdev/Hex/releases/download/v#{version}/Hex-#{version}.zip"
  name "Hex"
  desc "On-device voice-to-text, started with a hotkey"
  homepage "https://github.com/salishdev/Hex"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Hex.app"

  uninstall quit: "com.salishdev.Hex"

  zap trash: [
    "~/.config/hex",
    "~/Library/Application Support/com.salishdev.Hex",
    "~/Library/Caches/com.salishdev.Hex",
    "~/Library/Preferences/com.salishdev.Hex.plist",
  ]
end
