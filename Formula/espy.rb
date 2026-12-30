class Espy < Formula
  desc "Flash, back up and monitor ESP32 boards"
  homepage "https://github.com/max-power/espy"
  url "https://github.com/max-power/espy/archive/refs/tags/v0.2.4.tar.gz"
  sha256 "cd9a0684262ccde3e6eedb311c727964918beeef69133799583e9a41b0413b2e"
  license "MIT"
  head "https://github.com/max-power/espy.git", branch: "main"

  depends_on xcode: ["26.0", :build]
  depends_on "esptool"
  depends_on macos: :sonoma

  def install
    # Homebrew already builds in a sandbox, and Swift's own cannot run inside it.
    ENV["SWIFT_BUILD_FLAGS"] = "--disable-sandbox"
    system "./bundle.sh"
    prefix.install "ESPY.app"
  end

  def caveats
    <<~EOS
      Put ESPY in /Applications (run this again after an upgrade):
        ditto "#{opt_prefix}/ESPY.app" /Applications/ESPY.app

      Coming from 0.2.2 or earlier, move the old ESPy.app in /Applications to the
      Trash first, or the copy keeps its old name and icon.

      To build firmware, ESPY also needs ESP-IDF:
        brew install espressif/eim/eim
        eim install
    EOS
  end

  test do
    assert_path_exists prefix/"ESPY.app/Contents/MacOS/ESPy"
  end
end
