# Installs the notarized Writeme app and its CLI: brew install --cask g4rcez/tap/writeme
# The CLI comes from the formula writeme-cli, because the app does not carry it.
# scripts/release-macos.sh of g4rcez/writeme-editor writes this file from scripts/homebrew/writeme.cask.rb.in.
cask "writeme" do
  version "2.17.0"
  sha256 "8da44fada7197cbd95e63efc864073292f0c37cf84f2d5cb48d9e075b6c3505e"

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
