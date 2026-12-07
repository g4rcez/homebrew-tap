# Installs the notarized Writeme app and its CLI: brew install --cask g4rcez/tap/writeme
# The CLI comes from the formula writeme-cli, because the app does not carry it.
# scripts/release-macos.sh of g4rcez/writeme-editor writes this file from scripts/homebrew/writeme.cask.rb.in.
cask "writeme" do
  version "2.16.1"
  sha256 "2473562532e7b2a4b78492f90ef1f0c244724d3049d811527e3553df14b9a94a"

  url "https://github.com/g4rcez/writeme-editor/releases/download/v#{version}/writeme-#{version}-arm64.dmg"
  name "Writeme"
  desc "Markdown note-taking application"
  homepage "https://writeme.dev/"

  depends_on arch: :arm64
  depends_on macos: :ventura

  depends_on formula: "g4rcez/tap/writeme-cli"

  app "writeme.app"

  zap trash: [
    "~/Library/Application Support/writeme",
    "~/Library/Caches/dev.writeme.app",
    "~/Library/Logs/writeme",
    "~/Library/Preferences/dev.writeme.app.plist",
    "~/Library/Saved Application State/dev.writeme.app.savedState",
  ]
end
