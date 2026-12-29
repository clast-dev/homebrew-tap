class ClastBrowserNightly < Formula
  desc "Browser service, CLI and MCP server for coding agents"
  homepage "https://github.com/clast-dev/browser"
  url "https://github.com/clast-dev/browser/releases/download/v0.1.0-nightly.20261228.a7b7ee11/clast-browser-0.1.0-nightly.20261228.a7b7ee11-linux-x86_64.tar.gz"
  version "0.1.0-nightly.20261228"
  sha256 "fbe8fe8b1d03fc0389802d2ed091791566d7f5d219a203f9ae14e14d0d54b069"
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
