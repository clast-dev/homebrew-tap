class ClastBrowserNightly < Formula
  desc "Browser service, CLI and MCP server for coding agents"
  homepage "https://github.com/clast-dev/browser"
  url "https://github.com/clast-dev/browser/releases/download/v0.1.0-nightly.20261229.6258e20b/clast-browser-0.1.0-nightly.20261229.6258e20b-linux-x86_64.tar.gz"
  version "0.1.0-nightly.20261229"
  sha256 "198de58403ff7da3203ccd1290fa8960a5c8399b14335bf93f4c71f88d0a521e"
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
