# Written by .build/homebrew-formula.sh in yama6a/subtitle-toolbox-go on each release.
class Stbox < Formula
  desc "Read, edit and write subtitle files"
  homepage "https://github.com/yama6a/subtitle-toolbox-go"
  license "MIT"

  bottle do
    root_url "https://github.com/yama6a/homebrew-tap/releases/download/stbox-5.1.25"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "67d26de2b70cd8f560e2db10b14146f6bff50a3ca93b5cf4979b368733294f90"
    sha256 cellar: :any_skip_relocation, ventura:      "5787fdc02312dca0c55ece1c6ab7be4413021ab124874215eda97a450beba520"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "3471c15e3a91b78977a4ecc4b0d4ff5ace04257ab1b64736ee7673370fbe0171"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "809cd44a597307e1dc7e52bd8d671dd4a3792c7cc010a328095172b5a76789cb"
  end

  on_macos do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.25/stbox_5.1.25_darwin_arm64.tar.gz"
      sha256 "5218a0e3135adaef980eba006a828e3a0f071319a46375060b1133072dfa139c"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.25/stbox_5.1.25_darwin_amd64.tar.gz"
      sha256 "2b3c5debebacc67336a9718dde9acdae3346b61fc2e42c489aecaf3917453a6c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.25/stbox_5.1.25_linux_arm64.tar.gz"
      sha256 "cf2b127df54fc772a92718cd759da444f81f394cff5b4bf3c04059382644a550"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.25/stbox_5.1.25_linux_amd64.tar.gz"
      sha256 "5405e94d145051722dea07687d3881d6577583a3e059f11992df97a6fc419a83"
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
