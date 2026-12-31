class Castle < Formula
  desc "Self-hosted content-addressed archive for immutable personal files"
  homepage "https://github.com/buntec/castle"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.20.0/castle-0.20.0-aarch64-apple-darwin.tar.gz"
      sha256 "86640102f7d9a17fcea698f4b71e61098183bd37bf9f371c81d1fa28a6c899e8"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.20.0/castle-0.20.0-x86_64-apple-darwin.tar.gz"
      sha256 "336c30489dd1258442f25532fb35db0d3c268ad450c5029184031cc76d26b6d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.20.0/castle-0.20.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4354927a2bdf2c8745089a278964644cbe14759e3ed2f2b6c4d4cee2ee1fddd7"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.20.0/castle-0.20.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b71737dcbbf9fe5b96b90182e35c20fde3f9cc1a262ceab1d2bdc4381db7ffe6"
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
