cask "devtracker" do
  version "0.2.0"
  sha256 :no_check

  url "https://github.com/guilhermeseckert/devtracker/releases/download/v#{version}/DevTracker_#{version}_aarch64.dmg"
  name "DevTracker"
  desc "Privacy-first macOS menubar app that tracks developer activity"
  homepage "https://github.com/guilhermeseckert/devtracker"

  depends_on macos: ">= :ventura"

  app "DevTracker.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/DevTracker.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.devtracker.DevTracker",
    "~/Library/LaunchAgents/com.devtracker.app.plist",
  ]
end
