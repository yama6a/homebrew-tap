# Written by .build/homebrew-formula.sh in yama6a/subtitle-toolbox-go on each release.
class Stbox < Formula
  desc "Read, edit and write subtitle files"
  homepage "https://github.com/yama6a/subtitle-toolbox-go"
  license "MIT"

  bottle do
    root_url "https://github.com/yama6a/homebrew-tap/releases/download/stbox-5.1.14"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "019ece90c3050853460f7519592e4ea2df6e7aad6ae4f6abd42e9ca185eccf4b"
    sha256 cellar: :any_skip_relocation, ventura:      "abacd0fa71a7aa93bb51950f96b717cbef22ceb3e3df55a5ebd54b72c7059f77"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "cab848061a3dda414c6888c01afa4c439e1587828a32b348e2be85f62d251cec"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "1d548ae59716f39e5998bc1e74501c48a59eb67ca349e85963d98bcda30d767b"
  end

  on_macos do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.14/stbox_5.1.14_darwin_arm64.tar.gz"
      sha256 "0dde091113ecd88f279d2105415629c8278a19dbe0d434348b3af3c4bbeca1a6"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.14/stbox_5.1.14_darwin_amd64.tar.gz"
      sha256 "8fb90ad61d731ca6b488555b53deb0d477c72650e038f68bb276d757bd7f25a1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.14/stbox_5.1.14_linux_arm64.tar.gz"
      sha256 "a2f17f6e98bbef8b4ca1c255ca7fade172b01c708f8b426e1d9e1da41f6050b0"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.14/stbox_5.1.14_linux_amd64.tar.gz"
      sha256 "8d06d2134d2cc2fdb7e759d159bec99d92718b698d79eedc585a6ea6f0836b65"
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
