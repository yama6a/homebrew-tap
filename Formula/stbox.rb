# Written by .build/homebrew-formula.sh in yama6a/subtitle-toolbox-go on each release.
class Stbox < Formula
  desc "Read, edit and write subtitle files"
  homepage "https://github.com/yama6a/subtitle-toolbox-go"
  license "MIT"

  bottle do
    root_url "https://github.com/yama6a/homebrew-tap/releases/download/stbox-5.1.36"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "3346e5a8420cd2411ca439532e477466015647948aa5a54e2eca9997bfc095dd"
    sha256 cellar: :any_skip_relocation, ventura:      "5dbe08a7d15ca0640bd980b9fc17c3bb4a077fd3a811e04468de808fd0d5ddf0"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "c784dc1c6e301411dadee6f3f11197febf967d3526672410e066b7f32c0dafd3"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "d8b2b9526f7a99fc5c1b45a7201b4385062d48e3c473486f8fed2e65584efd27"
  end

  on_macos do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.36/stbox_5.1.36_darwin_arm64.tar.gz"
      sha256 "21b8dfecd18989a96233b28481e753c48b4e173cc054f3b8af421dca827319bf"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.36/stbox_5.1.36_darwin_amd64.tar.gz"
      sha256 "8575da4558a7de651fc32e83da5b9032cb67d128aeb02283c8bc41577d22753f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.36/stbox_5.1.36_linux_arm64.tar.gz"
      sha256 "f45d3b5b52196d9b37f0a45ee96f854bee0dbe994139618adf7d6b5011a098fc"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.36/stbox_5.1.36_linux_amd64.tar.gz"
      sha256 "6009e23b6501bc01568e5457e5d13ce9d8a98b19d5e785b00aac9ef509cf77ec"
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
