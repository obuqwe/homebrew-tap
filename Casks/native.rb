cask "native" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.4"
  sha256 arm:   "c0a631116f5b164846f682cedc09948cf1a15e77c7b6435d9934bb729998985c",
         intel: "df30dbbda3d9e29392cc18a8342d080631ccec6d59e7cbf832f7ac37bf5f267e"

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
