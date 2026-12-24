class ClastBrowserNightly < Formula
  desc "Browser service, CLI and MCP server for coding agents"
  homepage "https://github.com/clast-dev/browser"
  url "https://github.com/clast-dev/browser/releases/download/v0.1.0-nightly.20261224.411604f/clast-browser-0.1.0-nightly.20261224.411604f-linux-x86_64.tar.gz"
  version "0.1.0-nightly.20261224"
  sha256 "0882c7a1b53c99617f0275145c7afaa3e48d5351ce9307a84907151126bee23f"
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
