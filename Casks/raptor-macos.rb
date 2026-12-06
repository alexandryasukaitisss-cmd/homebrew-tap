cask "raptor-macos" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.0"
  sha256 arm:   "855aed3b974b0089161e2994a6135ed16fd2224a7c1a28717ddf358f7f6ad7a9",
         intel: "e00fcf7bdf9edb2f95c81290be69355b84c054ac6a42709f032822d342fe29b3"

  url "https://github.com/alexandryasukaitisss-cmd/raptor-macos/releases/download/v#{version}/Raptor-v#{version}-macos-#{arch}.zip"
  name "Raptor"
  desc "Calm, lightweight native macOS companion for Rex terminal sessions, Hermes Agent, and local models"
  homepage "https://github.com/alexandryasukaitisss-cmd/raptor-macos"

  auto_updates true
  depends_on macos: ">= :sequoia"

  app "Raptor.app"

  caveats <<~EOS
    Raptor is ad-hoc signed (not Apple-notarized).
    If macOS Gatekeeper blocks first launch:
      1. Click "Done" -> System Settings -> Privacy & Security -> "Open Anyway"
      2. Or run: xattr -dr com.apple.quarantine "/Applications/Raptor.app"

    Install Rex separately for live terminal panels: https://www.superlogical.com/rex/download
  EOS
end
