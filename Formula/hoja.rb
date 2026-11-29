class Hoja < Formula
  desc "Theme-aware terminal PDF, paper, and LaTeX reader for Ghostty and Rex"
  homepage "https://hoja.crafter.run"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/crafter-station/hoja/releases/download/v0.2.0/hoja-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "47af80a722c4f509251e4843eea3ced7225990008b8fbfbd0009a0647a95e026"
    end

    on_intel do
      url "https://github.com/crafter-station/hoja/releases/download/v0.2.0/hoja-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "243af9cf2c952661748557532844c4c23e9087fcbef2c2977f10699a6acb3c79"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/crafter-station/hoja/releases/download/v0.2.0/hoja-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fe78ee328543a99b2ad59105e41795981a4578bb5362cbd6a1597919514e5733"
    end

    on_intel do
      url "https://github.com/crafter-station/hoja/releases/download/v0.2.0/hoja-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d78378d0d42378789a4c82d5ee533fb5b1c8f3c7c9dea141550cf85c0162e071"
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
