# Written by .build/homebrew-formula.sh in yama6a/subtitle-toolbox-go on each release.
class Stbox < Formula
  desc "Read, edit and write subtitle files"
  homepage "https://github.com/yama6a/subtitle-toolbox-go"
  license "MIT"

  bottle do
    root_url "https://github.com/yama6a/homebrew-tap/releases/download/stbox-5.1.26"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "3da98f92f0ff48f461836c6875b0c5947b5ceb9ca5ed7232cc6e9f79ba2f6228"
    sha256 cellar: :any_skip_relocation, ventura:      "c3c1791b36aee5d28364ff8aa057dc9d3d5d28e08a7f0dc85ef28c7a3a8253a3"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "d843cbd71d0aa9872f4858daec0f53ba95d2a9ed1aece656f399a66e44cbf7f6"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "0ef3116ab8919eef44c45c0088ce5919618010c7acc4fa6c68ac8428fd00c274"
  end

  on_macos do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.26/stbox_5.1.26_darwin_arm64.tar.gz"
      sha256 "4c43249a822b8d6454f770447b7e1e6751643b96d95f612c25e4fe642f3269a1"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.26/stbox_5.1.26_darwin_amd64.tar.gz"
      sha256 "de045ff5db538520a6603daefc14cc9d52e16f46f87388b8810af513a2a532e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.26/stbox_5.1.26_linux_arm64.tar.gz"
      sha256 "3bf48c1c567c05164c8ccc7811f89c27809d60085541eecc326732d2ac07f069"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.26/stbox_5.1.26_linux_amd64.tar.gz"
      sha256 "dcc50f8d8f68f9b4a5e221e7e8a321cc55077b36422257eff87f9fc79a702f15"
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
