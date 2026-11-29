class Hoja < Formula
  desc "Theme-aware terminal PDF, paper, and LaTeX reader for Ghostty and Rex"
  homepage "https://hoja.crafter.run"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/crafter-station/hoja/releases/download/v0.1.0/hoja-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "4a81cc06bf1b4920460a5502f24131ab8c9c65b1113c58ea41bcf61aa41854fb"
    end

    on_intel do
      url "https://github.com/crafter-station/hoja/releases/download/v0.1.0/hoja-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "957a00dd8c9e984694f8789421c20ad06bf18f8c35aec68dc096744aedf58e1a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/crafter-station/hoja/releases/download/v0.1.0/hoja-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b35344a028260e829ae5cc4affdd0f942b2e1cd49be764dd2bf1249add95f8f3"
    end

    on_intel do
      url "https://github.com/crafter-station/hoja/releases/download/v0.1.0/hoja-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "76f9931c08c27fe44cc4152c89dc0eb94189b62f14422947d71ea38dc18564b2"
    end
  end

  def install
    bin.install "hoja"
  end

  def caveats
    <<~EOS
      Run the one-time PDFium setup and terminal check:
        hoja setup
        hoja doctor
    EOS
  end

  test do
    assert_match "hoja #{version}", shell_output("#{bin}/hoja --version")
  end
end
