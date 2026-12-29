class Espy < Formula
  desc "Flash, back up and monitor ESP32 boards"
  homepage "https://github.com/max-power/espy"
  url "https://github.com/max-power/espy/archive/refs/tags/v0.2.2.tar.gz"
  sha256 "860bb090428ad3fd9f30010af2eb1a6f372bcff8016ab02af7dffb462d980970"
  license "MIT"
  head "https://github.com/max-power/espy.git", branch: "main"

  depends_on xcode: ["26.0", :build]
  depends_on "esptool"
  depends_on macos: :sonoma

  def install
    # Homebrew already builds in a sandbox, and Swift's own cannot run inside it.
    ENV["SWIFT_BUILD_FLAGS"] = "--disable-sandbox"
    system "./bundle.sh"
    prefix.install "ESPy.app"
  end

  def caveats
    <<~EOS
      Put ESPy in /Applications (run this again after an upgrade):
        ditto "#{opt_prefix}/ESPy.app" /Applications/ESPy.app

      To build firmware, ESPy also needs ESP-IDF:
        brew install espressif/eim/eim
        eim install
    EOS
  end

  test do
    assert_path_exists prefix/"ESPy.app/Contents/MacOS/ESPy"
  end
end
