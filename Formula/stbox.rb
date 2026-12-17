# Written by .build/homebrew-formula.sh in yama6a/subtitle-toolbox-go on each release.
class Stbox < Formula
  desc "Read, edit and write subtitle files"
  homepage "https://github.com/yama6a/subtitle-toolbox-go"
  license "MIT"

  bottle do
    root_url "https://github.com/yama6a/homebrew-tap/releases/download/stbox-5.1.22"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "80704a92a25484c7eac021d87a6cd598625bba775df9da55710cb4c6e56eeb83"
    sha256 cellar: :any_skip_relocation, ventura:      "fb40577f556a7c089898c2b840c4de49d57d0d7ae1c358c08826a72ed69ec30b"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "8ba4b896866168bad2b9ffd450036d732675e15257215eaefb75dfd6fcab37f4"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "fe0b9a430fb2e16adb404597e98464422370285c5609ff0110807ec404ff7601"
  end

  on_macos do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.22/stbox_5.1.22_darwin_arm64.tar.gz"
      sha256 "3234026bfde53acc84fbb0cbc27cc7480a561929afdc15a5bf33d6637e9ffc7a"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.22/stbox_5.1.22_darwin_amd64.tar.gz"
      sha256 "07f026feb64daa8b5c5d10013a23db80e1afa1c731bbd86cd7fafae693b5d5cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.22/stbox_5.1.22_linux_arm64.tar.gz"
      sha256 "9636dcc6acf97bbf69c147536f59a2629d03b22d8a492b6448bc2c003bf57e41"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.22/stbox_5.1.22_linux_amd64.tar.gz"
      sha256 "4d049dee3011a24f313837e8ac5e31fa77b33367dd705d7f9862af255cdd0cf3"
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
