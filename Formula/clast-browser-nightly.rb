class ClastBrowserNightly < Formula
  desc "Browser service, CLI and MCP server for coding agents"
  homepage "https://github.com/clast-dev/browser"
  url "https://github.com/clast-dev/browser/releases/download/v0.1.0-nightly.20261226.4425b75/clast-browser-0.1.0-nightly.20261226.4425b75-linux-x86_64.tar.gz"
  version "0.1.0-nightly.20261226"
  sha256 "9ac1a9415e9522d4ec15519090f3f7d6f365402b9513523b2f1bf8d47e7addd0"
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
