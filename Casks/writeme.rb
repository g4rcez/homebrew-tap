# Installs the notarized Writeme app and its CLI: brew install --cask g4rcez/tap/writeme
# The CLI comes from the formula writeme-cli, because the app does not carry it.
# scripts/release-macos.sh of g4rcez/writeme-editor writes this file from scripts/homebrew/writeme.cask.rb.in.
cask "writeme" do
  version "2.18.2"
  sha256 "2117b2fa21e0f28bf5d9feedd70c130ac18e6238c10144f4f294e664eb1fa2b4"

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
