# typed: strict
# frozen_string_literal: true

cask "dawonax" do
  version "1.0.6"
  sha256 "666e9fae79ce19ca20b5a6a08b90fd573ea47b1c2f3962987db4f35612c32c0e"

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
