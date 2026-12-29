# Written by .build/homebrew-formula.sh in yama6a/subtitle-toolbox-go on each release.
class Stbox < Formula
  desc "Read, edit and write subtitle files"
  homepage "https://github.com/yama6a/subtitle-toolbox-go"
  license "MIT"

  bottle do
    root_url "https://github.com/yama6a/homebrew-tap/releases/download/stbox-5.1.33"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "670389ebdeec26c8b373cc924254afda26a276f2dfb5ed5ba0de98b9bfeb95bf"
    sha256 cellar: :any_skip_relocation, ventura:      "2b2ab6eb22cee4657b302e56b227ea54dad7bd488415515e688f3d5319c90a60"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "e30becb32a3111a6e52f42f7370a94401c1000b8fd6de85b9c91221a49f58db3"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "be1316ce6d46c079eb2db7ddd378b1aab114e4008ad5fa2ae451f5e6a8639eb4"
  end

  on_macos do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.33/stbox_5.1.33_darwin_arm64.tar.gz"
      sha256 "a13ef6d582da07b720e0571010b983e95e644cfaf73dbd365addaecedcc809a2"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.33/stbox_5.1.33_darwin_amd64.tar.gz"
      sha256 "e3508ac12c4f6c9f01bd2fd2c5ecb4825b6148caba3b5f1ca95fc06d89c37bf9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.33/stbox_5.1.33_linux_arm64.tar.gz"
      sha256 "1ef8ac72de5328574da7eb5ad2458d5f84e0716ff54f79bea097139612157829"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.33/stbox_5.1.33_linux_amd64.tar.gz"
      sha256 "0231f2db1f4dcf04431fdcf309014428a52f9b961706805bd0e19ba98aab2934"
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
