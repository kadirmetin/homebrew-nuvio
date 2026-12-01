cask "nuvio" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.41-alpha"
  sha256 arm:   "df500cfef1e22311ac2e4550c1ced3d46d85c3b2e8744f3deed5e79fec7cdb11",
         intel: "cc1c7c6a18654897046c25b7d5fcccd3528a7f8c90c4d6fc5044a3d4bb74e14b"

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
