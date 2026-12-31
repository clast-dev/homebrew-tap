class ClastBrowserNightly < Formula
  desc "Browser service, CLI and MCP server for coding agents"
  homepage "https://github.com/clast-dev/browser"
  url "https://github.com/clast-dev/browser/releases/download/v0.1.0-nightly.20261231.e0e6a6f4/clast-browser-0.1.0-nightly.20261231.e0e6a6f4-linux-x86_64.tar.gz"
  version "0.1.0-nightly.20261231"
  sha256 "d5c66e6789bbf0bf5b8f93b939789b617c02ad486663c9e76eedf89d92b9e669"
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
