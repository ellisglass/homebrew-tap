cask "nnts" do
  version "1.0.0"
  sha256 "c9bc91bf6116587bc48928b552c5819880add4c2b6f928549a181d7743199db5"

  url "https://github.com/ellisglass/nnts/releases/download/v#{version}/NNTS.dmg"
  name "NNTS"
  desc "Driverless caps lock remote for Chrome/Brave/Edge/Vivaldi profiles, first-letter app switching & Copy-on-Select"
  homepage "https://nnts.almosteleven.com"

  depends_on macos: :sonoma

  app "NNTS.app"

  caveats <<~EOS
    NNTS #{version} ships ad-hoc signed without Apple Developer ID notarization.
    On first launch (macOS 15/26+), open System Settings → Privacy & Security → Open Anyway,
    or clear the quarantine attribute in Terminal:
      xattr -dr com.apple.quarantine /Applications/NNTS.app

    Grant control permission for your macOS version:
      macOS 14–26:     System Settings → Privacy & Security → Accessibility
      macOS 27.0–27.2: System Settings → Privacy & Security → Device Control and Data Access
      macOS 27.3+:     System Settings → Privacy & Security → System & App Protection Override
                       (click + to add /Applications/NNTS.app, confirm 5× OK + Allow;
                       after upgrading, remove with – and re-add with +)
  EOS

  zap trash: [
    "~/Library/Application Support/NNTS",
    "~/Library/Application Support/com.almosteleven.nnts",
    "~/Library/Caches/com.almosteleven.nnts",
    "~/Library/Preferences/com.almosteleven.nnts.plist",
  ]
end
