class Hoja < Formula
  desc "Theme-aware terminal PDF, paper, and LaTeX reader for Ghostty and Rex"
  homepage "https://hoja.crafter.run"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/crafter-station/hoja/releases/download/v0.2.2/hoja-v0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "0a57037d1da09440e89efbc323f17e1a231a007959f48f9869e1fca6097d311b"
    end

    on_intel do
      url "https://github.com/crafter-station/hoja/releases/download/v0.2.2/hoja-v0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "8ffe0da6ecd0185df6b59a9b7ac70d42fa6a3679b41d8e810c97b398564cc837"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/crafter-station/hoja/releases/download/v0.2.2/hoja-v0.2.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4bb27ce3e12031eab90c21aa745f35371c830113f54f1dd6eb2fd7d3baf11cea"
    end

    on_intel do
      url "https://github.com/crafter-station/hoja/releases/download/v0.2.2/hoja-v0.2.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "835401590695441d4b55c78fed494e6ce9032a31d1941bcdd1df53c1b708d495"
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
