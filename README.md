# Homebrew tap

```bash
brew install max-power/tap/espy
```

[ESPy](https://github.com/max-power/espy) is a small Mac app for ESP32 boards. It is built from source on your Mac,
so this takes a minute or two. `esptool` is installed with it.

Then put the app in `/Applications` (run the same again after an upgrade):

```bash
ditto "$(brew --prefix espy)/ESPy.app" /Applications/ESPy.app
```

To build firmware with ESPy you also need ESP-IDF:

```bash
brew install espressif/eim/eim
```

```bash
eim install
```
