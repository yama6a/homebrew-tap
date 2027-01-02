# Written by .build/homebrew-formula.sh in yama6a/subtitle-toolbox-go on each release.
class Stbox < Formula
  desc "Read, edit and write subtitle files"
  homepage "https://github.com/yama6a/subtitle-toolbox-go"
  license "MIT"

  bottle do
    root_url "https://github.com/yama6a/homebrew-tap/releases/download/stbox-5.1.38"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "bad3b0d94494a45afb3763a1f85304a0937820e3026a1da77e72196d5a5af5a5"
    sha256 cellar: :any_skip_relocation, ventura:      "e5aba326cb584e3266860bdbec83605fc16d9fa45440ce7d21f95101f2b46ea3"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "2887a63721d9d7608fa5980afbf1d3edf9751bbac2c5450c9f7fcc23a48c3586"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "67a4fbf86492a7c59b0e2a1606d2374de881b6c6483574d09038fd166bca6e0b"
  end

  on_macos do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.38/stbox_5.1.38_darwin_arm64.tar.gz"
      sha256 "891a3e4c96307466cdd23982e01db7a76c2a3db549e41c01196b1bf61bb937dc"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.38/stbox_5.1.38_darwin_amd64.tar.gz"
      sha256 "8d1e8f4945a5c8c419fbcbe7d16d38d7eff14e7219c4026d6d8a36944f5fff9d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.38/stbox_5.1.38_linux_arm64.tar.gz"
      sha256 "f8f85d1decc7206828e51bd1ceacebdc4ac96169b8d8a466e7555e4f87d02135"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.38/stbox_5.1.38_linux_amd64.tar.gz"
      sha256 "970b6e45ca398cf6ee1bb91f64787dd5a81e95f34086f538574599e9a4463674"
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
