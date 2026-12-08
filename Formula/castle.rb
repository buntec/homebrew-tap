class Castle < Formula
  desc "Self-hosted content-addressed archive for immutable personal files"
  homepage "https://github.com/buntec/castle"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.7.0/castle-0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "a434f357fbd5eb3033a3be306f91ce7f2b44df465f896145d2867b1d5f4e6a9b"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.7.0/castle-0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "af4e7e8bb2137f87c5e2805e7966fd645e9515e6dabbc9112da6c0fc1af10425"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.7.0/castle-0.7.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f23443a28263fe069f8d041fc3acd7ffeb4049384c71f45e2ea7e4ca02a46e61"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.7.0/castle-0.7.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "aebbbc15a7dde83e62728d796eb90aec05ff03a4ac965b6842b81b171f412bfc"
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
