class Castle < Formula
  desc "Self-hosted content-addressed archive for immutable personal files"
  homepage "https://github.com/buntec/castle"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.20.1/castle-0.20.1-aarch64-apple-darwin.tar.gz"
      sha256 "5d53ff5a4ae642f6ba54e1a020b07c60aabfc9e44b693c486c4651e56d862541"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.20.1/castle-0.20.1-x86_64-apple-darwin.tar.gz"
      sha256 "bf2d9f20bcb1609de4b0267c63081d60c7a6d1b91e387b74682394df25792adc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.20.1/castle-0.20.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b6a453e31c9b63085be51aa41043cf426326092ad16503a51b41380e2101213f"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.20.1/castle-0.20.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6a7a0934a6be1caaf93afa87cc584c3d23309f90f9f4049c5bff46052cd325d8"
    end
  end

  def install
    bin.install "castle"
  end

  def caveats
    <<~EOS
      castle uses these optional tools when they are on PATH:
        brew install poppler djvulibre ffmpeg tesseract
      Run `castle reindex` after installing one (`--ocr` for OCR).
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/castle --version")
    store = testpath/"store"
    (testpath/"in/note.txt").write "hello from castle"
    system bin/"castle", "--store", store, "ingest", testpath/"in"
    assert_match "note.txt", shell_output("#{bin}/castle --store #{store} find hello")
  end
end
