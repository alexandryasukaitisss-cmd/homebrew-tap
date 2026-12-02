cask "cadence" do
  version "0.4.1"
  sha256 "cf12ebc12df8b42c0e2e7494c007caa5fabda4e13ee6c8a26035aee07b50fb3c"

  url "https://github.com/alexandryasukaitisss-cmd/cadence-macos/releases/download/v#{version}/Cadence-#{version}-macos-arm64.zip"
  name "Cadence"
  desc "Native macOS workspace for Apple Music and RSS podcasts with unified queue"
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
