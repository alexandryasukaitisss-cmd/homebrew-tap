cask "purrcore" do
  version "0.8.0"
  sha256 "8e9cd7c65cb1adfcbe1ecf10234f8c171eb0e01f7b4c75835443c19b8c7f4ca5"

  url "https://github.com/alexandryasukaitisss-cmd/purrcore/releases/download/v#{version}/PurrCore-#{version}-macos-arm64.zip"
  name "PurrCore"
  desc "Keep your own pet in your macOS menu bar + CPU/GPU/RAM/SSD, USB-C/EDID & Services/Tunnels monitor"
  homepage "https://github.com/alexandryasukaitisss-cmd/purrcore"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "PurrCore.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/PurrCore.app"],
                   must_succeed: false
  end

  caveats <<~EOS
    PurrCore is ad-hoc signed (not Apple-notarized).
    If macOS Gatekeeper blocks first launch:
      1. Click "Done" -> System Settings -> Privacy & Security -> "Open Anyway"
      2. Or run: xattr -dr com.apple.quarantine "/Applications/PurrCore.app"
  EOS
end
