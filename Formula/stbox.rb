# Written by .build/homebrew-formula.sh in yama6a/subtitle-toolbox-go on each release.
class Stbox < Formula
  desc "Read, edit and write subtitle files"
  homepage "https://github.com/yama6a/subtitle-toolbox-go"
  license "MIT"

  bottle do
    root_url "https://github.com/yama6a/homebrew-tap/releases/download/stbox-5.1.15"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "d02fac89ee5112924751a6f6119fb1589ea60d560f9d1b999df789f71acdbaac"
    sha256 cellar: :any_skip_relocation, ventura:      "b1b13813ee9dc462633468c062808ae70efe954b018b33880f58da79c2342242"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "e880a342f226f96a6a983922a0d257e648454a6569062a2f0a12fc1a34aa8e07"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "b0190b47afc883edf95b280c54b89130804f1396cb9df5be91e44028e8287c2e"
  end

  on_macos do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.15/stbox_5.1.15_darwin_arm64.tar.gz"
      sha256 "196455cdd556628fc76f05f9e65634c93a58495a58cc05ff97b4d38327dea606"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.15/stbox_5.1.15_darwin_amd64.tar.gz"
      sha256 "f1df481771cd15547afcdc68d8f390973254ff5ecf7163848e47b7ece690a1f0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.15/stbox_5.1.15_linux_arm64.tar.gz"
      sha256 "a440cac1c80a1a5861a78d1a4408bdaff57959f5aa516e99c8b3e4c76a586a61"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.15/stbox_5.1.15_linux_amd64.tar.gz"
      sha256 "db1e62b4f9b3cf2bdf6380c60bc4c73d0310a119daaf38f28d3e5b5320e3523b"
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
