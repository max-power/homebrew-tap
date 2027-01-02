cask "espy" do
  version "0.2.5"
  sha256 "015be9ad39463a72f3f4b8b578ada0b90c6947ae495f960f3836ebd44700684a"

  url "https://github.com/max-power/espy/releases/download/v#{version}/ESPY-#{version}.zip"
  name "ESPY"
  desc "Flash, back up and monitor ESP32 boards"
  homepage "https://github.com/max-power/espy"

  depends_on arch: :arm64
  depends_on formula: "esptool"
  depends_on macos: :sonoma

  app "ESPY.app"

  # Backups and board names in Application Support stay: a backup may be the only copy of a board's firmware.
  zap trash: "~/Library/Preferences/io.github.max-power.espy.plist"

  caveats <<~EOS
    To build firmware, ESPY also needs ESP-IDF:
      brew install espressif/eim/eim
      eim install
  EOS
end
