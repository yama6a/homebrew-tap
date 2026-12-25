# Written by .build/homebrew-formula.sh in yama6a/subtitle-toolbox-go on each release.
class Stbox < Formula
  desc "Read, edit and write subtitle files"
  homepage "https://github.com/yama6a/subtitle-toolbox-go"
  license "MIT"

  bottle do
    root_url "https://github.com/yama6a/homebrew-tap/releases/download/stbox-5.1.30"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "f3f6a3b41bd336cf0b22059a40203ada6f0588d3c13d776352f7e9a5a192a647"
    sha256 cellar: :any_skip_relocation, ventura:      "cfe00fcc9c54fab16cdf664ce3788a2ec579f26a1d5841ea6d427a8e3b8ebbcb"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "fcba8c638c79182ec83dccd8b0a08cdb584f7d48c8aba83f300e9c906b91f618"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "f59b57db39dfd868ed506552081bb9bab8b7f2f9220f66f5fd137faba99c9caf"
  end

  on_macos do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.30/stbox_5.1.30_darwin_arm64.tar.gz"
      sha256 "5bb1552b63daed83763dedbd3efc794ad755fbc9232385212e0205574fbb847a"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.30/stbox_5.1.30_darwin_amd64.tar.gz"
      sha256 "c6959b2369f9b7ebcfe105e7e604462f0217cb37b2df50e5eabe928444d0bed5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.30/stbox_5.1.30_linux_arm64.tar.gz"
      sha256 "384705cf5b3e49151cc264dfacb6748bdd960d68133fdde71394f9d88834c5c9"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.30/stbox_5.1.30_linux_amd64.tar.gz"
      sha256 "4ae38c32dc984581bfcd15663d7cc0897acfcbc6e7ded44efa45cef07e2d3076"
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
