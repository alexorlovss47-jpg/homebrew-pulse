cask "pulse" do
  version "0.2.0"
  sha256 "5a9ad3b66c27f09fab7cba2231f34cfb96bbcc58453b1b4dae7975172ace531c"

  url "https://github.com/alexorlovss47-jpg/pulse/releases/download/v#{version}/Pulse_#{version}_aarch64.dmg"
  name "Pulse"
  desc "Native system monitor for Apple Silicon macOS — real temperatures and power without sudo"
  homepage "https://github.com/alexorlovss47-jpg/pulse"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :big_sur

  app "Pulse.app"

  zap trash: [
    "~/Library/Application Support/com.pulse.monitor",
    "~/Library/Caches/com.pulse.monitor",
    "~/Library/Preferences/com.pulse.monitor.plist",
    "~/Library/Saved Application State/com.pulse.monitor.savedState",
    "~/Library/Logs/com.pulse.monitor",
  ]
end
