# Homebrew tap

```bash
brew install --cask max-power/tap/espy
```

[ESPY](https://github.com/max-power/espy) is a small Mac app for ESP32 boards, for Apple silicon and macOS 14 or
later. This puts it, signed and notarized, in `/Applications` and installs `esptool` with it. `brew upgrade`
updates it.

To build firmware with ESPY you also need ESP-IDF:

```bash
brew install espressif/eim/eim
```

```bash
eim install
```
