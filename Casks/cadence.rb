cask "cadence" do
  version "0.3.0"
  sha256 "e2c7594e53509a0a54056f269b042fb7f85aa22e3e0837b80beb875283607ff9"

  url "https://github.com/alexandryasukaitisss-cmd/cadence-macos/releases/download/v#{version}/Cadence-#{version}-macos-arm64.zip"
  name "Cadence"
  desc "Native macOS menu bar Apple Music controller with instant lyrics, favorites, and zero idle wakeups"
  homepage "https://github.com/alexandryasukaitisss-cmd/cadence-macos"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "Cadence.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Cadence.app"],
                   must_succeed: false
  end

  caveats <<~EOS
    Cadence is ad-hoc signed (not Apple-notarized).
    If macOS Gatekeeper blocks first launch:
      1. Click "Done" -> System Settings -> Privacy & Security -> "Open Anyway"
      2. Or run: xattr -dr com.apple.quarantine "/Applications/Cadence.app"
  EOS
end
