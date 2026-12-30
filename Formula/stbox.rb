# Written by .build/homebrew-formula.sh in yama6a/subtitle-toolbox-go on each release.
class Stbox < Formula
  desc "Read, edit and write subtitle files"
  homepage "https://github.com/yama6a/subtitle-toolbox-go"
  license "MIT"

  bottle do
    root_url "https://github.com/yama6a/homebrew-tap/releases/download/stbox-5.1.34"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "72a073379497f3572040f8ae93ead49b827493a12878f5697709d89506c9a561"
    sha256 cellar: :any_skip_relocation, ventura:      "f4b7b093333e767a343556b71771a68773351d667888638ab5a78674d0902aeb"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "dc36b98e2359f7e37c40e285a18f17737d27633e1d0d6084bef93f2119f5d9a3"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "cbc48c30981586e1ad6f171375a3ea7e818e1d3b926bcfd148274ef29cc7bdb9"
  end

  on_macos do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.34/stbox_5.1.34_darwin_arm64.tar.gz"
      sha256 "3882349cde87969cccac73ef876e414d146412c7b21ffc27e94d3b235449a9cb"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.34/stbox_5.1.34_darwin_amd64.tar.gz"
      sha256 "921ddc0f197f66c86915966f8c86d316b88de5a888f5619809749f56c5638a09"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.34/stbox_5.1.34_linux_arm64.tar.gz"
      sha256 "3a4390f2d5b21adf031feeb20aa5e5fe4fbee1681ff8d312d1a5faab0cd5d095"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.34/stbox_5.1.34_linux_amd64.tar.gz"
      sha256 "ef5293e1b8074025ddbd806be460b2739632edef28d34e13b0b43abc0522b22e"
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
