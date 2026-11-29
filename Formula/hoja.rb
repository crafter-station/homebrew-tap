class Hoja < Formula
  desc "Theme-aware terminal PDF, paper, and LaTeX reader for Ghostty and Rex"
  homepage "https://hoja.crafter.run"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/crafter-station/hoja/releases/download/v0.2.1/hoja-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "1d35d13d639a06357c1abe7a0d964782edea3fe38e87a1b3654c629ec8dbf409"
    end

    on_intel do
      url "https://github.com/crafter-station/hoja/releases/download/v0.2.1/hoja-v0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "45774d671b711cdc95c7835b02f5065f5e7d9eaafaed3fa761d808d47d552d32"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/crafter-station/hoja/releases/download/v0.2.1/hoja-v0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "32289a2d16c0ebac8dd6004555bb38a0bee2500d734d051e9ee5c73ef0323478"
    end

    on_intel do
      url "https://github.com/crafter-station/hoja/releases/download/v0.2.1/hoja-v0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b5ea56a9b41e61a8d10553fdc7717bde70f9c5f769a1f9deb61f5e1f98c50a1c"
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
