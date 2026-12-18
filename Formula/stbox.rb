# Written by .build/homebrew-formula.sh in yama6a/subtitle-toolbox-go on each release.
class Stbox < Formula
  desc "Read, edit and write subtitle files"
  homepage "https://github.com/yama6a/subtitle-toolbox-go"
  license "MIT"

  bottle do
    root_url "https://github.com/yama6a/homebrew-tap/releases/download/stbox-5.1.23"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "e9925efe3e40bed44c87de9b7be43c69f346431c635fdb5363b09b4526253c54"
    sha256 cellar: :any_skip_relocation, ventura:      "ec893d417be74a9ce6e4a4a7371b60fc5452072f9e523e8c02b0bd8e63b2838e"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "3c4e80bde5a3e6ac7a9ba73130304f05a0a90141884ecc3962bd3f925d795355"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "cd359488c8a5796ffe7c075acf2c62a712b06fa7710d01feb823b2b5ea088cf1"
  end

  on_macos do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.23/stbox_5.1.23_darwin_arm64.tar.gz"
      sha256 "a5a2ef520792b3de1c8df5b03f75a24d06c5cc7b6a7484a9cfd66a8ece89301d"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.23/stbox_5.1.23_darwin_amd64.tar.gz"
      sha256 "b80e9f57b64bb4db2577654d2fcdf9d3c1246e033435c012d9c5461624ac5846"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.23/stbox_5.1.23_linux_arm64.tar.gz"
      sha256 "9e6ef0e2fb5da9e086ce795dd99fcf4dc614fa4f76889cd2eca5d9dd34209183"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.23/stbox_5.1.23_linux_amd64.tar.gz"
      sha256 "e45de4405d014f35386d83f78b96812c249b5e52a73556437b14bc5f76b106d4"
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
