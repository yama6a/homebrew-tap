# Written by .build/homebrew-formula.sh in yama6a/subtitle-toolbox-go on each release.
class Stbox < Formula
  desc "Read, edit and write subtitle files"
  homepage "https://github.com/yama6a/subtitle-toolbox-go"
  license "MIT"

  bottle do
    root_url "https://github.com/yama6a/homebrew-tap/releases/download/stbox-5.1.17"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "45364586dbdbd03823fd60ea899f450aefd7ae6e36a4eb56f9c39b86b3d7ca56"
    sha256 cellar: :any_skip_relocation, ventura:      "f433b25e375e8388f76477435a626d1ae8fd4a65eb6d228001f23a06035f3034"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "7c23451e7783a458f9d6e5108a3f3bd7a96677b2e1e0d9029a531e37a7b9175b"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "ae671c70d14c77b73b96f08fb640f5ae825213b3d4ddb13d4aeb3ce8492e62d5"
  end

  on_macos do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.17/stbox_5.1.17_darwin_arm64.tar.gz"
      sha256 "1d93b0d58f06f103eebbc280279431ae780f29208c36f7b6a65ff246f7dbd6b3"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.17/stbox_5.1.17_darwin_amd64.tar.gz"
      sha256 "047b75d65fd15f94133938b4bbbdb2ffee2db9b1b1c0a62be096f6f7774169a4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.17/stbox_5.1.17_linux_arm64.tar.gz"
      sha256 "4479db75d2b709a03000c7c4d846d56cd0004607426fd50fff85f417738d65bc"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.17/stbox_5.1.17_linux_amd64.tar.gz"
      sha256 "6858e607327089dfd5d7f52cd944e10c6b83c835b9fcba1acdf8f075da2f72fb"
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
