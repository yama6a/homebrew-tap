# Written by .build/homebrew-formula.sh in yama6a/subtitle-toolbox-go on each release.
class Stbox < Formula
  desc "Read, edit and write subtitle files"
  homepage "https://github.com/yama6a/subtitle-toolbox-go"
  license "MIT"

  bottle do
    root_url "https://github.com/yama6a/homebrew-tap/releases/download/stbox-5.1.12"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "0247d8e65eddfc57d30a492551070d8ac8dad9ed447a1802b11c33a3425ec8ae"
    sha256 cellar: :any_skip_relocation, ventura:      "ebd15ff02739095acd3c41289dacd296d9a3bf8c6cf55932882d516201cf0041"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "88d2c379869a4d074f8f37f1c09f4b051e5355645606b72a4b1503b40d6b9fb5"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "8a0a16347f7dd78bea30da041df10d786613418a789cbfc324c6696dafc31ca5"
  end

  on_macos do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.12/stbox_5.1.12_darwin_arm64.tar.gz"
      sha256 "c5e9ef78210c77f382684d48a51f94124d754af5cdb2621fb021970538eb1454"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.12/stbox_5.1.12_darwin_amd64.tar.gz"
      sha256 "37a938beac3dbeee040de9d8d744bc52c708c424e8cdc385d4f53258f87b4381"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.12/stbox_5.1.12_linux_arm64.tar.gz"
      sha256 "d145e0a58472887d34b57fab8f5a1e64fa0882b8b51f782b4631e91b4ecc22d9"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.12/stbox_5.1.12_linux_amd64.tar.gz"
      sha256 "9ff5a5d6a56e75f8bfdf45f448039e1ec58c25db7b239968c11fa5148e8f4e69"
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
