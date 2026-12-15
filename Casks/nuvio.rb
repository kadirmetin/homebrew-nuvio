cask "nuvio" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.44-beta"
  sha256 arm:   "b2b1481dfd2b413d9586e7b09799e15c167adefe62794cf31f6d40341a57040a",
         intel: "2dc99bdff8ce2669fa7ba8b8cf891ec619a76ef45861195ba3700357e979e680"

  url "https://github.com/NuvioMedia/NuvioDesktop/releases/download/#{version}/Nuvio-macOS-#{arch}-#{version}.dmg"
  name "Nuvio"
  desc "Media client for browsing, collecting, downloading, and streaming"
  homepage "https://github.com/NuvioMedia/NuvioDesktop"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-[a-z0-9.]+)?)$/i)
    strategy :github_latest
  end

  depends_on :macos

  app "Nuvio.app"

  postflight_steps do
    # The upstream app is ad-hoc signed but not notarized.
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Nuvio.app"]
  end

  zap trash: [
    "~/Library/Application Support/Nuvio",
    "~/Library/Caches/com.nuvio.media.desktop",
    "~/Library/Caches/Nuvio",
    "~/Library/HTTPStorages/com.nuvio.media.desktop",
    "~/Library/WebKit/com.nuvio.media.desktop",
  ]
end
