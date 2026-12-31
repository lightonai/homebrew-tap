class Colgrep < Formula
  desc "Semantic code search powered by ColBERT"
  homepage "https://github.com/lightonai/next-plaid"
  version "1.8.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lightonai/next-plaid/releases/download/v1.8.6/colgrep-aarch64-apple-darwin.tar.xz"
      sha256 "c201d3f546cb743d28dd075137696a6c561cb4bb976b6536af8a87dd9a132819"
    end

    on_intel do
      url "https://github.com/lightonai/next-plaid/releases/download/v1.8.6/colgrep-x86_64-apple-darwin.tar.xz"
      sha256 "3b7532f414f2b6dc2395d46cf5f5ea33471e04eba93545c17ceea01c4b45c626"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lightonai/next-plaid/releases/download/v1.8.6/colgrep-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e68abca005950df9ee20745af8c37f89a2180556f8f8ad0aef12513d3e7d1d34"
    end

    on_arm do
      url "https://github.com/lightonai/next-plaid/releases/download/v1.8.6/colgrep-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "836a71c0af44f13f291e08bcf1828fd5c107d8323161bacf78612b1bfb1338d0"
    end
  end

  def install
    bin.install "colgrep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/colgrep --version")
  end
end
