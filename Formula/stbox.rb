# Written by .build/homebrew-formula.sh in yama6a/subtitle-toolbox-go on each release.
class Stbox < Formula
  desc "Read, edit and write subtitle files"
  homepage "https://github.com/yama6a/subtitle-toolbox-go"
  license "MIT"

  bottle do
    root_url "https://github.com/yama6a/homebrew-tap/releases/download/stbox-5.1.28"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "c96ca2b0144453b6a8da1951a440b1c060a5465b26d6390e43cbb1cacc07e7d4"
    sha256 cellar: :any_skip_relocation, ventura:      "f00e9187e6057622076049d4e575cb4e73f5e5064b56e3981279181cfda82371"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "d8048809532fe3d333fb38bc26ca17ecdd1ceb68211ece62d40754f8705da9da"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "14052c420ed64a4d58f6b41954122988d5fd5ddbfdbb708ce79535aac3cf3e41"
  end

  on_macos do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.28/stbox_5.1.28_darwin_arm64.tar.gz"
      sha256 "217df26d9c12ccaa09c579f1d9db62b1997e9bc203f2b9caf620b16ce032e687"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.28/stbox_5.1.28_darwin_amd64.tar.gz"
      sha256 "98ba32f8956a4e658ada902a5ad590b3d92b16c60e501ecb5cd9ec6dbfb91a83"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.28/stbox_5.1.28_linux_arm64.tar.gz"
      sha256 "54f559c51484ddaec535dcf2a70c5caaca0022b6e40b3a53d3beca0c83d4bba3"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.28/stbox_5.1.28_linux_amd64.tar.gz"
      sha256 "54bfdd9dbc419f15407cab6a09e47b44aa8c3d7ff236bee1c48cf86bf51a655b"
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
