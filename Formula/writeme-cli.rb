# Installs only the notarized Writeme CLI: brew install g4rcez/tap/writeme-cli
# The cask (brew install --cask g4rcez/tap/writeme) installs the app and depends on this formula.
# scripts/release-macos.sh of g4rcez/writeme-editor writes this file from scripts/homebrew/writeme-cli.rb.in.
class WritemeCli < Formula
  desc "Open notes and query Writeme from the command-line"
  homepage "https://writeme.dev/"
  url "https://github.com/g4rcez/writeme-editor/releases/download/v2.16.0/writeme-darwin-arm64"
  version "2.16.0"
  sha256 "eacd8cd84da4a42406b2d63a7ae7a98636d9eaaee5a56a81d7c083205310d391"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "writeme-darwin-arm64" => "writeme"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/writeme --help")
    assert_match "42", shell_output("#{bin}/writeme expr '40 + 2'")
    # The binary must arrive as Apple notarized it.
    system "/usr/bin/codesign", "--verify", "--strict", bin/"writeme"
    assert_match "TeamIdentifier=GH3F86PTMX", shell_output("/usr/bin/codesign -dv #{bin}/writeme 2>&1")
  end
end
