# Written by .build/homebrew-formula.sh in yama6a/subtitle-toolbox-go on each release.
class Stbox < Formula
  desc "Read, edit and write subtitle files"
  homepage "https://github.com/yama6a/subtitle-toolbox-go"
  license "MIT"

  bottle do
    root_url "https://github.com/yama6a/homebrew-tap/releases/download/stbox-5.1.19"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "41b391749fcdc97489e122a15c1136fea5b820e9c96015b24044d17885fad9f1"
    sha256 cellar: :any_skip_relocation, ventura:      "49860712727027ecc769d8e471551cb69d857d48506268c6d38a70091009050e"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "ceece6f2489e238d1afabf9de14f4388d593890a83dea20d5c345067be214805"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "ff7296f903c4d27c029c9e7f009890127ecb6bce415a6b7ab3fd82bbe6760a32"
  end

  on_macos do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.19/stbox_5.1.19_darwin_arm64.tar.gz"
      sha256 "2f00ed277075ec7ea4f73d018214f910a027199771446c6c085c9e4c52c9d1d6"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.19/stbox_5.1.19_darwin_amd64.tar.gz"
      sha256 "24c0042532882dd9f16a5c8eb51b9c05c0eb4aa1d14f650d4d836917db2e31ab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.19/stbox_5.1.19_linux_arm64.tar.gz"
      sha256 "73cf58e69eb40c604c0e72d3605d5d8d1d21378beee768052f56dfa7c9401f4e"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.19/stbox_5.1.19_linux_amd64.tar.gz"
      sha256 "d1c4c1ee719b1c090b70b2454856f998280711ed01ae1b7c4f2d2b0343b07a3e"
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
