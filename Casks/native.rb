cask "native" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.3"
  sha256 arm:   "641176c711603b4b73a4ee13e7ff425a5381c369080c53e9bae19b2c03c8b849",
         intel: "78ac79d6a1c64742076d58a445f98458ada4a487626bd886f6b0e7c6f3b7569e"

  url "https://github.com/obuqwe/native-tunnel/releases/download/v#{version}/Native-macos-#{arch}.dmg"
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
