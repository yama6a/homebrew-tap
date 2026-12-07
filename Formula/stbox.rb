# Written by .build/homebrew-formula.sh in yama6a/subtitle-toolbox-go on each release.
class Stbox < Formula
  desc "Read, edit and write subtitle files"
  homepage "https://github.com/yama6a/subtitle-toolbox-go"
  license "MIT"

  bottle do
    root_url "https://github.com/yama6a/homebrew-tap/releases/download/stbox-5.1.16"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "cb4699087e1a21a81b575a915ab9dbb7ce29557c5fbd7652bdb0cd7b7a56c58b"
    sha256 cellar: :any_skip_relocation, ventura:      "19bc1e9016234a62d07e245446ad0b4cf05f844ac8eab42f1e17de9e62cc93e2"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "ac71ecbacc2c210e2bd6828f0212e44f429a58dfba6699246b7eba5d73b5cde5"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "840744a1068d32b7f4687556f96ca2055f56b401a70a388596b595a4aaab8100"
  end

  on_macos do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.16/stbox_5.1.16_darwin_arm64.tar.gz"
      sha256 "a5172694b296c4967f13706af43e4cdbdb4da3b01dcbed880944fbd849096821"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.16/stbox_5.1.16_darwin_amd64.tar.gz"
      sha256 "04d7ca1b255ebd10768df9a2a6c4d2ba14c3c9528fc700ae0f8cdcabb7376a98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.16/stbox_5.1.16_linux_arm64.tar.gz"
      sha256 "81ff0b02efab2e43f3a2c4a15852399a8e297f8ff3f5a2b887d74931b962397b"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.16/stbox_5.1.16_linux_amd64.tar.gz"
      sha256 "2bd3fa2bdb7d15e4054a37523910b63db7e43d2f7770438cdf1db9f191c65823"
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
