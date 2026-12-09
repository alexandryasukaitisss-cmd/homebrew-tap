# Homebrew Tap

Official Homebrew Cask tap for native, local-first macOS apps built in Swift (Apple Silicon; `raptor-macos` also supports Intel).

## Install any app in one command

```sh
brew tap aliaksandryasiukatsis/tap
```

| Cask | App | Description | Install |
| --- | --- | --- | --- |
| `raptor-macos` | [Raptor](https://github.com/aliaksandryasiukatsis/raptor-macos) | Calm native companion for [Rex](https://www.superlogical.com/rex) terminals, Hermes Agent & local LLMs (`⌘J` to blocked panels) | `brew install --cask aliaksandryasiukatsis/tap/raptor-macos` |
| `purrcore` | [PurrCore](https://github.com/aliaksandryasiukatsis/purrcore) | Menu bar CPU, RAM & per-core monitor with a running cat (0 idle wakeups) | `brew install --cask aliaksandryasiukatsis/tap/purrcore` |
| `cadence` | [Cadence](https://github.com/aliaksandryasiukatsis/cadence-macos) | Fast native Apple Music menu bar controller with lyrics & favorites | `brew install --cask aliaksandryasiukatsis/tap/cadence` |
| `worklight` | [WorkLight](https://github.com/aliaksandryasiukatsis/worklight-macos) | On-Air / Busy Light controller for Home Assistant RGB lamps + CoreAudio auto-busy | `brew install --cask aliaksandryasiukatsis/tap/worklight` |
| `ambientdisplay` | [AmbientDisplay](https://github.com/aliaksandryasiukatsis/ambient-display-macos) | Webcam-based hardware DDC auto-brightness for external monitors via BetterDisplay | `brew install --cask aliaksandryasiukatsis/tap/ambientdisplay` |
| `ha-pip-cam` | [HA PiP Cam](https://github.com/aliaksandryasiukatsis/ha-pip-cam-macos) | Floating Picture-in-Picture live camera viewer for go2rtc / HLS + Home Assistant sensors | `brew install --cask aliaksandryasiukatsis/tap/ha-pip-cam` |

> [!NOTE]
> **First launch on macOS (not Apple-notarized):** Releases are ad-hoc signed, so macOS Gatekeeper will show *"Apple could not verify `<App>` is free of malware"* on first launch. To open once:
> - **Without Terminal:** click **Done** (not *Move to Trash*), open **System Settings → Privacy & Security**, scroll down to **Security**, and click **Open Anyway**.
> - **Or via Terminal:** `xattr -dr com.apple.quarantine "/Applications/<AppName>.app"`

## License

MIT. See [LICENSE](LICENSE).
