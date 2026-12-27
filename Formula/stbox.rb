# Written by .build/homebrew-formula.sh in yama6a/subtitle-toolbox-go on each release.
class Stbox < Formula
  desc "Read, edit and write subtitle files"
  homepage "https://github.com/yama6a/subtitle-toolbox-go"
  license "MIT"

  bottle do
    root_url "https://github.com/yama6a/homebrew-tap/releases/download/stbox-5.1.31"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "4f8f0cb541cc5b125f8967376e443f30a196193c1b9e865849c85e4db524d07f"
    sha256 cellar: :any_skip_relocation, ventura:      "c52089a14659480f440a878d825a3ab4d921258776af24558968a3b7f4607c73"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "f76f2f577350087dd4b1b1b0229633966ca9fe226a823a3531af79f61662e45f"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "dbd8ec114ef515dd06dfe5f9781b8514477846db1e1bed46c9cd41a9ed876439"
  end

  on_macos do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.31/stbox_5.1.31_darwin_arm64.tar.gz"
      sha256 "8f48e67f2484cd844fd3ff85ac9372b9a0b76f05bef76d7f705f113af9ac7f44"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.31/stbox_5.1.31_darwin_amd64.tar.gz"
      sha256 "bdc2e3be6d5e2cdbfa05ce5123bd3049154250d4dadfc6befe786cc1f4fab448"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.31/stbox_5.1.31_linux_arm64.tar.gz"
      sha256 "b1ac8652514e493d3dab2d6cb1146a8e85dbbdb5b1dbbc6727ba7afbee27abdb"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.31/stbox_5.1.31_linux_amd64.tar.gz"
      sha256 "23413ab47451dcccffc00e8159c2348345e827c9dc3885ddbf50ed8fda2c982b"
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
