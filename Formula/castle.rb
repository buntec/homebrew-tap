class Castle < Formula
  desc "Self-hosted content-addressed archive for immutable personal files"
  homepage "https://github.com/buntec/castle"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.3.0/castle-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "503131ee9be98b7f2b105ced99af6ad63ad04ce15b6eb191f5a2f622aebdd023"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.3.0/castle-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "736818056219972595515fc130b4888783e42dda060c14bc25bce674715684ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.3.0/castle-0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "628090060a626f6d1e1ed58820e2779bb0b28d23917206f881937c43afd3121d"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.3.0/castle-0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "14d5407f6d1ff3b23bcb35f084a433a39f20afe511eaf7d0c6e99ae2c2115f6c"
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
