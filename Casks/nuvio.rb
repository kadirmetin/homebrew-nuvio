cask "nuvio" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.42-alpha"
  sha256 arm:   "f8fc3e684bcc2c2fb03228b21bf7970143a50f80c9fd1df5ea90264b1508e85f",
         intel: "ee8e51fea11b9dd6d6f1ce51577452530817bfa84af28aadba6678bbecce778d"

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
