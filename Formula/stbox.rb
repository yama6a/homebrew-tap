# Written by .build/homebrew-formula.sh in yama6a/subtitle-toolbox-go on each release.
class Stbox < Formula
  desc "Read, edit and write subtitle files"
  homepage "https://github.com/yama6a/subtitle-toolbox-go"
  license "MIT"

  bottle do
    root_url "https://github.com/yama6a/homebrew-tap/releases/download/stbox-5.1.21"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "feb025ab5f3e77f6a15e4d463933901c480f549b81c81e9b797da07b073f182a"
    sha256 cellar: :any_skip_relocation, ventura:      "b25d231d3837ba8c39ea6e72c76021b295f18732c577099ebfb53bdce33e4d81"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "3a273244f82775f757818ee53cef582ee241bca5478e3c277bbf252b8277ffc7"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "cbdfd21393ee4ad6852796d0a2af95eedd2c6e2e8aabea7866b9be6abd2319ff"
  end

  on_macos do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.21/stbox_5.1.21_darwin_arm64.tar.gz"
      sha256 "51fbec8b2a13deb6aee246ef225baaf22dfc969464fae890c092310509c1be91"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.21/stbox_5.1.21_darwin_amd64.tar.gz"
      sha256 "111f8a28137f5f7672b3002516f61f03d82332fea665871228f298a377f172de"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.21/stbox_5.1.21_linux_arm64.tar.gz"
      sha256 "c99fd15f0793708418c1bb115b44fbc2e5361813739be6c58411b1ced95557ed"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.21/stbox_5.1.21_linux_amd64.tar.gz"
      sha256 "d4d4a68cd5883f599bc3219a6445b65bf0f520e5bde39f5235846b116a596842"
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
