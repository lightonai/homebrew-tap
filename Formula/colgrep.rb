class Colgrep < Formula
  desc "Semantic code search powered by ColBERT"
  homepage "https://github.com/lightonai/next-plaid"
  version "1.8.8"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lightonai/next-plaid/releases/download/v1.8.8/colgrep-aarch64-apple-darwin.tar.xz"
      sha256 "de880807b9c4648f357ec5645f54298c6ff7b877495caa5dc7baa8c8bc184c2e"
    end

    on_intel do
      url "https://github.com/lightonai/next-plaid/releases/download/v1.8.8/colgrep-x86_64-apple-darwin.tar.xz"
      sha256 "f6af957bd00d1cb5861eec193c62767ca3882644e854ea5ce21d6d15283561b7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lightonai/next-plaid/releases/download/v1.8.8/colgrep-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "62798f2ed540e3fca477734155fe01fb2a2c83750e6c8b687e6f678de5faa62f"
    end

    on_arm do
      url "https://github.com/lightonai/next-plaid/releases/download/v1.8.8/colgrep-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "621c5249e05e5277d04be2688da1a9e4b2d2a1847db0f574ea17c10634059387"
    end
  end

  def install
    bin.install "colgrep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/colgrep --version")
  end
end
