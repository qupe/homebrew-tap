cask "glidify" do
  version "2.0.3,14"
  sha256 "a22400f8ad890e6ad7d72074ad9e283dc28ab615af5eabea79d0952bf9dd30a0"

  url "https://github.com/qupe/Glidify/releases/download/exp-#{version.csv.first}-b#{version.csv.second}/Glidify-#{version.csv.first}-b#{version.csv.second}-arm64.dmg"
  name "Glidify"
  desc "Native macOS Spotify client built with SwiftUI and AppKit"
  homepage "https://glidify.de/"

  livecheck do
    url "https://github.com/qupe/Glidify/releases"
    regex(/^(?:exp|v)-?(\d+(?:\.\d+)+)(?:-b(\d+))?$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        match = release["tag_name"]&.match(regex)
        next if match.blank?

        match[2].present? ? "#{match[1]},#{match[2]}" : match[1]
      end
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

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
