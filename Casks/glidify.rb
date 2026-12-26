cask "glidify" do
  version "2.1.1,16"
  sha256 "eb07923243db032cc95f99a95100d6fc4fbeee77db0c6edb755ee043e1f65c7d"

  url "https://github.com/qupe/Glidify/releases/download/v#{version.csv.first}/Glidify-#{version.csv.first}-b#{version.csv.second}-arm64.dmg"
  name "Glidify"
  desc "Native macOS Spotify client built with SwiftUI and AppKit"
  homepage "https://glidify.de/"

  livecheck do
    url "https://github.com/qupe/Glidify/releases"
    regex(/^Glidify-(\d+(?:\.\d+)+)-b(\d+)-arm64\.dmg$/i)
    strategy :github_releases do |json, regex|
      json.flat_map do |release|
        next [] if release["draft"] || release["prerelease"]

        Array(release["assets"]).filter_map do |asset|
          match = asset["name"]&.match(regex)
          match ? "#{match[1]},#{match[2]}" : nil
        end
      end
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Glidify.app"

  zap trash: [
    "~/Library/Application Support/Glidify",
    "~/Library/Caches/com.qupe.Glidify",
    "~/Library/Logs/Glidify",
    "~/Library/Preferences/com.qupe.Glidify.plist",
  ]

  caveats <<~EOS
    Glidify is ad-hoc signed (not notarized by Apple).
    If macOS Gatekeeper blocks the first launch, run:
      xattr -cr /Applications/Glidify.app
    or install with:
      brew install --cask --no-quarantine qupe/tap/glidify
  EOS
end
