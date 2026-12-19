# Written by .build/homebrew-formula.sh in yama6a/subtitle-toolbox-go on each release.
class Stbox < Formula
  desc "Read, edit and write subtitle files"
  homepage "https://github.com/yama6a/subtitle-toolbox-go"
  license "MIT"

  bottle do
    root_url "https://github.com/yama6a/homebrew-tap/releases/download/stbox-5.1.24"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "403e41e6b614ecd63a6a212f98bc5b795345420c953bcf473eb46f3ee7a373d5"
    sha256 cellar: :any_skip_relocation, ventura:      "ff73834bc6a5f14c4a00b5e9075a7f03442a03e81734adb3a41db3eedd29c799"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "17db793bb05b6b7d6b5b3efd8691f7edc6a49d02519ffb2bfb3fba9ee340b31f"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "e18b57b51abbde3a76895ce3a6da4fa93a5a914a34da8ea56b89e8f6e57d547b"
  end

  on_macos do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.24/stbox_5.1.24_darwin_arm64.tar.gz"
      sha256 "f0d089dd50c76882408d0bd52e3ea37a345db864ac6d05316e57a7bb74e6de58"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.24/stbox_5.1.24_darwin_amd64.tar.gz"
      sha256 "07f9181274d9bdb047b4e0e488c1f2c0b3b88f39cdd73b1df0b23fbe8efd391c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.24/stbox_5.1.24_linux_arm64.tar.gz"
      sha256 "5d4c3455e4f9cba2168dd80d43b9eab90f0b6b46d37cbb9864f28132e757a052"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.24/stbox_5.1.24_linux_amd64.tar.gz"
      sha256 "f2a518409ab61ce440d3fc36afd46b0406b0e59f5a33f7825b1dd2073a516e28"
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
