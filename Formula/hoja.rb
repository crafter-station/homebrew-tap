class Hoja < Formula
  desc "Theme-aware terminal PDF, paper, and LaTeX reader for Ghostty and Rex"
  homepage "https://hoja.crafter.run"
  version "0.2.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/crafter-station/hoja/releases/download/v0.2.3/hoja-v0.2.3-aarch64-apple-darwin.tar.gz"
      sha256 "a6e88d26fe84a2d9b59e577eb875b52873518c843340bf37cc7a302170986a7c"
    end

    on_intel do
      url "https://github.com/crafter-station/hoja/releases/download/v0.2.3/hoja-v0.2.3-x86_64-apple-darwin.tar.gz"
      sha256 "4b281255057cddefdad3452da4ad9ff16e9e02b25af3c5c044424a830b8d0ead"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/crafter-station/hoja/releases/download/v0.2.3/hoja-v0.2.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f9569faee847a9599ae38082fcbcc5852907e14b55fa9a19a95557c7d170708b"
    end

    on_intel do
      url "https://github.com/crafter-station/hoja/releases/download/v0.2.3/hoja-v0.2.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4e7362885b84170dec0a73eaf76801b819131b73c9a7c6e90a24aad5b4dcee28"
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
