# typed: strict
# frozen_string_literal: true

cask "dawonax" do
  version "1.0.3"
  sha256 "72ff980b79d5cfd374b3876e376d6e5bcc52af46958acd62e18b0a927f40aaa6"

  url "https://github.com/whereisdw/dawonax-mac/releases/download/v#{version}/DawonAX-#{version}-macOS.dmg"
  name "DawonAX"
  desc "15-minute background disk space monitor and 365-day local storage trend"
  homepage "https://whereisdw.github.io/dawonax-mac/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "DawonAX.app"

  uninstall quit: "com.dawonax.desktop"

  zap trash: [
    "~/Library/Application Support/DawonAX",
    "~/Library/Preferences/com.dawonax.desktop.plist",
  ]
end
