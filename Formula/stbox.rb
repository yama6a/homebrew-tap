# Written by .build/homebrew-formula.sh in yama6a/subtitle-toolbox-go on each release.
class Stbox < Formula
  desc "Read, edit and write subtitle files"
  homepage "https://github.com/yama6a/subtitle-toolbox-go"
  license "MIT"

  bottle do
    root_url "https://github.com/yama6a/homebrew-tap/releases/download/stbox-5.1.27"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "d899ad52aca8e903586400f56c3ca806747ec13b053bec03325f9343f8f18396"
    sha256 cellar: :any_skip_relocation, ventura:      "ed4bd3d07b3bc591b412358057fd9986f70a7b21ab0e9cabd89fd2d4f148f32d"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "c88a168709fc6696463bfff4e9773b2f110395a2a4f2a18435eaba48fbfde8f9"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "2673cfb735e45b30ebfcedcd3f3c3f05a06b86610cf4ec4413b920c8c206c6dd"
  end

  on_macos do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.27/stbox_5.1.27_darwin_arm64.tar.gz"
      sha256 "d3107e30f75022fb2d289dbcb2dcabf8b13251903b6d4bb3dea0eb903e36c599"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.27/stbox_5.1.27_darwin_amd64.tar.gz"
      sha256 "cb431c8cd5e0f5012939a3045ae706bec8874486e55f68db2ad5f85296d3d635"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.27/stbox_5.1.27_linux_arm64.tar.gz"
      sha256 "cd8e7525071c6bd902342dea06bd15edf2b2d235e9037469665dccb0d6597345"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.27/stbox_5.1.27_linux_amd64.tar.gz"
      sha256 "5959ede7e9ceecf9c4a88de6eba532bc7a596c4270e353a146fef3bc55cc878d"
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
