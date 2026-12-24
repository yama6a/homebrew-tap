# Written by .build/homebrew-formula.sh in yama6a/subtitle-toolbox-go on each release.
class Stbox < Formula
  desc "Read, edit and write subtitle files"
  homepage "https://github.com/yama6a/subtitle-toolbox-go"
  license "MIT"

  bottle do
    root_url "https://github.com/yama6a/homebrew-tap/releases/download/stbox-5.1.29"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "4410861b680527ac2a645e43b8cf1263273b58a9dd19e957aab6e93ebdf513d2"
    sha256 cellar: :any_skip_relocation, ventura:      "2085ca72a8d7c8c6cb578f099ba4caa57028a5c621a2ee8315e664df6724a022"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "78b01dbdeab42120699371207e702cc9640154d485ba5cb88b0ecff7d9d1671a"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "a1f811f1e1258382e38ed824d8290b39570230655a3e53dc4527595c9c90edf0"
  end

  on_macos do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.29/stbox_5.1.29_darwin_arm64.tar.gz"
      sha256 "896a9e6fc2d9c25bc1156518f2eeab1a1ef336e23074b9f595a44834dc0009c5"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.29/stbox_5.1.29_darwin_amd64.tar.gz"
      sha256 "b4653df0dab81d4f20b54678f5ded292e83ed125fe5b2ded9f7aacc50d0a128f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.29/stbox_5.1.29_linux_arm64.tar.gz"
      sha256 "5af744354c3a30a7f479bebf7a09246655dce4265d90f59e61e2b4d4b07a6efd"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.29/stbox_5.1.29_linux_amd64.tar.gz"
      sha256 "30899fdb40932cf3a7f2d320975e81c7ecd66c6f3f9a224cb8281d0ed9a0062a"
    end
  end

  def install
    bin.install "stbox"
    prefix.install "THIRD_PARTY_NOTICES.md"
  end

  def caveats
    <<~TEXT
      stbox reads cue images with its built-in glyph OCR engine.
      To use the Tesseract engine instead, install Tesseract too:
        brew install tesseract
    TEXT
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/stbox --version").strip
  end
end
