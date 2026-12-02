# Written by .build/homebrew-formula.sh in yama6a/subtitle-toolbox-go on each release.
class Stbox < Formula
  desc "Read, edit and write subtitle files"
  homepage "https://github.com/yama6a/subtitle-toolbox-go"
  license "MIT"

  bottle do
    root_url "https://github.com/yama6a/homebrew-tap/releases/download/stbox-5.1.13"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "134ce5529615f99af8375e4486c9cac18b3222bee6e8fcec5339e93e4bb0cc89"
    sha256 cellar: :any_skip_relocation, ventura:      "004bc780b20dd98c90e9acad2fee93f46babd3bafb8e102a6b1f94ff869532a2"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "ce810cabb3f2096834b28727a7b149f1d9a3bb24384fc5c4f9e0887896946bdb"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "98d35232eee29edb1cf2204651b31a68f56d400fd192015dca172ec2a0c0785f"
  end

  on_macos do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.13/stbox_5.1.13_darwin_arm64.tar.gz"
      sha256 "e01ba80ca40c7176bf2a1b71fe5dcd2c062f1648d83e1d14f7f0f57154c962e4"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.13/stbox_5.1.13_darwin_amd64.tar.gz"
      sha256 "c54eac83025171bce78ae9be0a63cddefc23324dfddebdde8d51fdc3537db67a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.13/stbox_5.1.13_linux_arm64.tar.gz"
      sha256 "40b7940787aa16fc5c7ef3d459eb38cc6f7d288e0170eb94b8ee369b7c90634f"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.13/stbox_5.1.13_linux_amd64.tar.gz"
      sha256 "7de3a0a71e054c7da111a29a2df5e8b0aef0f3dacc120e648cff2369096648c6"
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
