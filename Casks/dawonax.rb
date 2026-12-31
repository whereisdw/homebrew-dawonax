# typed: strict
# frozen_string_literal: true

cask "dawonax" do
  version "1.0.10"
  sha256 "dd5f3a482dee40c6a77b4ee6e5eccd7ed198922c7dde933acc3b41eb768f2916"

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
