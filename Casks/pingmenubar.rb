cask "pingmenubar" do
  version "0.0.4"
  sha256 "dba0fb5aab893a78b5dcc0d3fa064b0e28e3d6f538e55c69f9b2791882c7248e"

  url "https://github.com/sratabix/ping-menubar/releases/download/v#{version}/PingMenubar-#{version}.zip"
  name "PingMenubar"
  desc "Menubar ping monitor"
  homepage "https://github.com/sratabix/ping-menubar"

  depends_on macos: :ventura

  app "PingMenubar.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/PingMenubar.app"]
  end

  zap trash: "~/Library/Preferences/com.pingmenubar.app.plist"

  caveats <<~EOS
    If macOS blocks the app on first launch, approve it under
    System Settings → Privacy & Security.
  EOS
end
