class ClastBrowserNightly < Formula
  desc "Browser service, CLI and MCP server for coding agents"
  homepage "https://github.com/clast-dev/browser"
  url "https://github.com/clast-dev/browser/releases/download/v0.1.0-nightly.20261230.793b1b0a/clast-browser-0.1.0-nightly.20261230.793b1b0a-linux-x86_64.tar.gz"
  version "0.1.0-nightly.20261230"
  sha256 "1a06ebc9969aaec2705cf92e594621a3b9fdf8534eb83ab279f8d061bc2bac53"
  license "Apache-2.0"

  depends_on arch: :x86_64
  depends_on :linux

  def install
    bin.install "clast-browser"
    doc.install "LICENSE", "NOTICE", "THIRD-PARTY-NOTICES.md"
  end

  test do
    assert_match(/\A#{Regexp.escape(version.to_s)}[.+\n]/, shell_output("#{bin}/clast-browser --version"))
  end
end
