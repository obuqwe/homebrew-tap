cask "native" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.1"
  sha256 arm:   "a365fe927c0073c394f7f0898c42b65f0784a6cd9d37a86e059d18ffd32f21cf",
         intel: "f4e38da24194116839569ca71592b7d043dfe9f702bce9872c67a00e0ce6e76e"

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
