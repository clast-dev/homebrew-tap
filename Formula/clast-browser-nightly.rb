class ClastBrowserNightly < Formula
  desc "Browser service, CLI and MCP server for coding agents"
  homepage "https://github.com/clast-dev/browser"
  url "https://github.com/clast-dev/browser/releases/download/v0.1.0-nightly.20261222.7ac797e/clast-browser-0.1.0-nightly.20261222.7ac797e-linux-x86_64.tar.gz"
  version "0.1.0-nightly.20261222.7ac797e"
  sha256 "14c4db1bbafeffbcffb6bc3e06cc1db81258bb13e16e7729e9701e68bdf39987"
  license "Apache-2.0"

  depends_on arch: :x86_64
  depends_on :linux

  def install
    bin.install "clast-browser"
    doc.install "LICENSE", "NOTICE", "THIRD-PARTY-NOTICES.md"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/clast-browser --version").strip.split("+").first
  end
end
