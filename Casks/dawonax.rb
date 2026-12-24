# typed: strict
# frozen_string_literal: true

cask "dawonax" do
  version "1.0.5"
  sha256 "b90bec6cafd1f8082e38fef060f75a65508d7df40d864266199b6123a7f8bca7"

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
