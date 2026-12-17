cask "native" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.0"
  sha256 arm:   "c0a34057f145d0184c99c50264a9bfeb9851081d0f9bc80a5d79a26b5dc96de2",
         intel: "1eabee2dcb5dca1debef4a5f96edbe2a59e9c904a1f9b55f04ef1a54c5952d60"

  url "https://github.com/obuqwe/native-tunnel/releases/download/v#{version}/Native-macos-#{arch}.zip"
  name "Native"
  desc "Native macOS VPN and proxy client powered by sing-box"
  homepage "https://github.com/obuqwe/native-tunnel"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Native.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Native.app"]
  end

  zap trash: [
    "~/Library/Application Support/NativeVPN",
    "~/Library/LaunchAgents/com.nativevpn.app.plist",
    "~/Library/Preferences/com.nativevpn.app.plist",
  ]
end
