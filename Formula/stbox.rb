# Written by .build/homebrew-formula.sh in yama6a/subtitle-toolbox-go on each release.
class Stbox < Formula
  desc "Read, edit and write subtitle files"
  homepage "https://github.com/yama6a/subtitle-toolbox-go"
  license "MIT"

  bottle do
    root_url "https://github.com/yama6a/homebrew-tap/releases/download/stbox-5.1.20"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "c2fd4397f1669d7f274c34b5c9c1158359f36c33138fc8336c25fb5fa1b8ffe3"
    sha256 cellar: :any_skip_relocation, ventura:      "ebbbeaea66286091dd5e58e45ad55a8accdbbe134be6dd13d4e4777eb437a0c0"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "bb4e3e96bbbadc2907cbe2c35358f992ae583a87836038b8326c0d7293527c4d"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "458433a4bd8b0fe55d6f0bb365776ea005ca2736973227b8d1219236c7269833"
  end

  on_macos do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.20/stbox_5.1.20_darwin_arm64.tar.gz"
      sha256 "c78c9170a0ed37220ad74d7ff1e4086d197fe37b7d30e982c4e8de5fb133ce2c"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.20/stbox_5.1.20_darwin_amd64.tar.gz"
      sha256 "9ad20d71fe8c86825f635b2bbcba64b17f420bfd278f445985ec7e5fe8889fd7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.20/stbox_5.1.20_linux_arm64.tar.gz"
      sha256 "f2b04c014e6c11efce9de313f06bcf03455512cff97341b96b95ef5a141a6a0e"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.20/stbox_5.1.20_linux_amd64.tar.gz"
      sha256 "2bcb756b0fea962cef4badda6759e3049615ae0c95c64e9204a2fb8188e89f66"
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
