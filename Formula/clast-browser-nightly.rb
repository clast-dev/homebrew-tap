class ClastBrowserNightly < Formula
  desc "Browser service, CLI and MCP server for coding agents"
  homepage "https://github.com/clast-dev/browser"
  url "https://github.com/clast-dev/browser/releases/download/v0.1.0-nightly.20261223.dde2855/clast-browser-0.1.0-nightly.20261223.dde2855-linux-x86_64.tar.gz"
  version "0.1.0-nightly.20261223"
  sha256 "94fb6062a8486a24774efee16d657d90692935faed4887683c41d7220b1576c2"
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
