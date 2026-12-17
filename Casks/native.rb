cask "native" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.1"
  sha256 arm:   "cafa92259edc58ebfc4bb758516b8c2fb8d5cf8530b511b7d424113b113f34ff",
         intel: "3f9e3d4e312892fa1d7e130592985c01ffdcc1103b31f67e4fb71aa148987dfd"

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
