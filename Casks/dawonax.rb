# typed: strict
# frozen_string_literal: true

cask "dawonax" do
  version "1.0.7"
  sha256 "e011df2327131e199d9ee1d4f0559af023a3dc15b4f574aaaaf8e6190828e331"

  url "https://github.com/whereisdw/dawonax-mac/releases/download/v#{version}/DawonAX-#{version}-macOS.dmg"
  name "DawonAX"
  desc "15-minute background disk space monitor and 365-day local storage trend"
  homepage "https://whereisdw.github.io/dawonax-mac/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "DawonAX.app"

  uninstall quit: "com.dawonax.desktop"

  zap trash: [
    "~/Library/Application Support/DawonAX",
    "~/Library/Preferences/com.dawonax.desktop.plist",
  ]
end
