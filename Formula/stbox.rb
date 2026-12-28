# Written by .build/homebrew-formula.sh in yama6a/subtitle-toolbox-go on each release.
class Stbox < Formula
  desc "Read, edit and write subtitle files"
  homepage "https://github.com/yama6a/subtitle-toolbox-go"
  license "MIT"

  bottle do
    root_url "https://github.com/yama6a/homebrew-tap/releases/download/stbox-5.1.32"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "44b3f39943a6e9f684c85659019521ff5fa0a6ff37d12a3eb6120a4b4f1f2ef4"
    sha256 cellar: :any_skip_relocation, ventura:      "4e6288a1b28d5f3378bf2929535b3283a3797150cadfd3df5b2f76c2e52dd0a6"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "2cd09b8ffc1a2202c88923c490a970672a689be0ddea896d828c24e1e6b6b530"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "7d28e318defd1a51ecc5d0042a7147fee24a01ae394d2113c8a981dc0752e34c"
  end

  on_macos do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.32/stbox_5.1.32_darwin_arm64.tar.gz"
      sha256 "a6104f07debccd57b22dd9ad7f4304199ac15ce6bf2966b740efed1d352453b4"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.32/stbox_5.1.32_darwin_amd64.tar.gz"
      sha256 "63bc458a75a2f0fa432415603aae4296777f8a6131cadd6a16b112922e547355"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.32/stbox_5.1.32_linux_arm64.tar.gz"
      sha256 "f1e7704dfa4896e8778940be21e2ff04c966cfae52cbf7c22dca7e584972d599"
    end
    on_intel do
      url "https://github.com/yama6a/subtitle-toolbox-go/releases/download/v5.1.32/stbox_5.1.32_linux_amd64.tar.gz"
      sha256 "b6b33cc84b2648ada7f764ea188fe700a92e3befbc7b086bbe7920d7b41b324f"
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
