cask "media-cleanup" do
  version "1.2.1"
  sha256 "8f1ee2af4d70a78b25e39020f3314475e0ecc7d66a7f8e372286003728b9eda7"

  url "https://github.com/mrkivan/media-cleanup/releases/download/v#{version}/MediaCleanup-#{version}.zip"
  name "Media Cleanup"
  desc "Find and clean up photos, videos and duplicates on external drives"
  homepage "https://github.com/mrkivan/media-cleanup"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Media Cleanup.app"

  zap trash: [
    "~/Library/Application Support/Media Cleanup",
    "~/Library/Caches/io.github.mrkivan.mediacleanup",
    "~/Library/HTTPStorages/io.github.mrkivan.mediacleanup",
    "~/Library/Preferences/io.github.mrkivan.mediacleanup.plist",
    "~/Library/Saved Application State/io.github.mrkivan.mediacleanup.savedState",
    "~/Library/WebKit/io.github.mrkivan.mediacleanup",
  ]

  caveats <<~EOS
    Video thumbnails need ffmpeg (optional):
      brew install ffmpeg

    This build is not notarized by Apple yet. On first launch macOS may block it:
    open System Settings > Privacy & Security and click "Open Anyway" for Media Cleanup.
  EOS
end
