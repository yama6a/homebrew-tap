# Written by .build/homebrew-formula.sh in yama6a/subtitle-toolbox-go on each release.
class Stbox < Formula
  desc "Read, edit and write subtitle files"
  homepage "https://github.com/yama6a/subtitle-toolbox-go"
  license "MIT"

  bottle do
    root_url "https://github.com/yama6a/homebrew-tap/releases/download/stbox-5.1.35"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "10a360b72835d925e2586104f75c97c92acba4d0d512894a117342f12f6b9b49"
    sha256 cellar: :any_skip_relocation, ventura:      "5301175d0fd40c16462bb3fd67cd5b1dd03412121436b9aec82ec05d544fcacb"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "a499cd9f641dd3909352ef487ccbed536a0cce81a3400081d8598648d0059f08"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "f08c38beb5062a9cdf6621e170949fa310ae9c8b3b56097b5a9da05d054aae74"
  end

  on_macos do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.35/stbox_5.1.35_darwin_arm64.tar.gz"
      sha256 "be1d614106f41a4aae7186946b41147fbf1c4c021ba1cb8b0b42d0e32d4135fc"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.35/stbox_5.1.35_darwin_amd64.tar.gz"
      sha256 "019b3c4d5a8690f13ab3cb38c8af01164ad32b67a476fe54be3598426d766e58"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.35/stbox_5.1.35_linux_arm64.tar.gz"
      sha256 "08194813900c24d89e77bb29b786934bdd1e94b56c2509c140e06b90b9dfdb99"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.35/stbox_5.1.35_linux_amd64.tar.gz"
      sha256 "d66a3414e3541e584cd7d0d7ffa28c5608b9aceb872ed79c8d72fca110d9907b"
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
