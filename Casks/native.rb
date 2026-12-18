cask "native" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.2"
  sha256 arm:   "ae70844960f430d67ea91c1947639362054ec5b508b271a3054d7224c50c9469",
         intel: "36fbdb942f07152d11b003b7366b0bd751405a1f0782243f7a50b4aa84858857"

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
