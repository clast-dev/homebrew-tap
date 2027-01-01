class ClastBrowserNightly < Formula
  desc "Browser service, CLI and MCP server for coding agents"
  homepage "https://github.com/clast-dev/browser"
  url "https://github.com/clast-dev/browser/releases/download/v0.1.0-nightly.20270101.756f5e65/clast-browser-0.1.0-nightly.20270101.756f5e65-linux-x86_64.tar.gz"
  version "0.1.0-nightly.20270101"
  sha256 "dd009d7337082968eecba59840d93ba9060f27d0585aba5a5d95fbcc79062834"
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
