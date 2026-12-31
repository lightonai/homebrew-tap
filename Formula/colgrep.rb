class Colgrep < Formula
  desc "Semantic code search powered by ColBERT"
  homepage "https://github.com/lightonai/next-plaid"
  version "1.8.7"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lightonai/next-plaid/releases/download/v1.8.7/colgrep-aarch64-apple-darwin.tar.xz"
      sha256 "aef42f8c74a2d10c9774458d7bc3dd92159ed534ee2b49c678fda19825dee481"
    end

    on_intel do
      url "https://github.com/lightonai/next-plaid/releases/download/v1.8.7/colgrep-x86_64-apple-darwin.tar.xz"
      sha256 "d296ac8b60ec9cab3ea386dd17520de69d51fc21db881ce8880bc07a199e94c6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lightonai/next-plaid/releases/download/v1.8.7/colgrep-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e21c9b1c81906e75b68ad20b941d4342db8bcf1588fbcf2793e567c7c579839d"
    end

    on_arm do
      url "https://github.com/lightonai/next-plaid/releases/download/v1.8.7/colgrep-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f5af0449d7c84cee6f2aefb3aec5b7622db4ca38f312c56688d3d55ce18ae0ab"
    end
  end

  def install
    bin.install "colgrep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/colgrep --version")
  end
end
