# Written by .build/homebrew-formula.sh in yama6a/subtitle-toolbox-go on each release.
class Stbox < Formula
  desc "Read, edit and write subtitle files"
  homepage "https://github.com/yama6a/subtitle-toolbox-go"
  license "MIT"

  bottle do
    root_url "https://github.com/yama6a/homebrew-tap/releases/download/stbox-5.1.37"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "5bd8827457b9b941b25450b0391f65aafded855e19f089a079f5ea0775e59dd0"
    sha256 cellar: :any_skip_relocation, ventura:      "289499d0b7ca81512582d02663e0dccbf8cc1b71d05d951ef42760df2b4ff48b"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "2b41acfb584b0d91a6331c405677528068987026e78036cbbf73b7f6edf6880f"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "bbb7618318515c0536cbcd173e4f90bc064de6d55a5b2d2fdc4ee17f8abaa7bf"
  end

  on_macos do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.37/stbox_5.1.37_darwin_arm64.tar.gz"
      sha256 "1077ca35c0358711d70c1615b6cbbbcbacfe59a4ab66b832b07a595ec9422f7c"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.37/stbox_5.1.37_darwin_amd64.tar.gz"
      sha256 "855f2afb1f512946038911a7c8693cd4224154b6a82f059540629075ed21de5f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.37/stbox_5.1.37_linux_arm64.tar.gz"
      sha256 "90650d8a0f2ece0cbae29265f36b70d924669ed7012ec082c1cd8610e57ee48f"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.37/stbox_5.1.37_linux_amd64.tar.gz"
      sha256 "fbae53a03f977d9f3044fb1a56402fbb9840b0ad76269e8d485ae0a6f185ba05"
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
