# Written by .build/homebrew-formula.sh in yama6a/subtitle-toolbox-go on each release.
class Stbox < Formula
  desc "Read, edit and write subtitle files"
  homepage "https://github.com/yama6a/subtitle-toolbox-go"
  license "MIT"

  bottle do
    root_url "https://github.com/yama6a/homebrew-tap/releases/download/stbox-5.1.18"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "d9f75f658267c6296d56b60d172f5a994690bfb9341abf6d8c764c2a914a4aec"
    sha256 cellar: :any_skip_relocation, ventura:      "543a91f444f7de5c913bec17e9832d6350999c7238e54821d0b83bdc201498d6"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "09dab7c35b8786e5b10692803e2c79acae9543799a87b4e910d3a44fb2e50c2b"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "d69ad7bb5e9d09cbb5e0565af09d29fc1ba8fb13c6708b3501a909cce14ee1bf"
  end

  on_macos do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.18/stbox_5.1.18_darwin_arm64.tar.gz"
      sha256 "cb7af3289cad8030f0539d6961eb780a97b96a181f4b68c2cd792fff55c7efd1"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.18/stbox_5.1.18_darwin_amd64.tar.gz"
      sha256 "70a7ce64da7cbaf714d75af0d66e7ad76d782af99cd8967a1bae98efa02cd70b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.18/stbox_5.1.18_linux_arm64.tar.gz"
      sha256 "e498c3993bbe9fc3f6972becbf9c4447ffff9de9b16f6907c3aabe55b2d082d1"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.18/stbox_5.1.18_linux_amd64.tar.gz"
      sha256 "b24aa1d2f69e458c9ddcf9ab969e8aecf21bf8dd4b7d0daced4f863acebdcc5b"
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
