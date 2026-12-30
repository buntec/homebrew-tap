class Castle < Formula
  desc "Self-hosted content-addressed archive for immutable personal files"
  homepage "https://github.com/buntec/castle"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.19.0/castle-0.19.0-aarch64-apple-darwin.tar.gz"
      sha256 "a9654ff6f31502796e95c3f01c362571a88e931c59e99bce812daff6b2fc2549"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.19.0/castle-0.19.0-x86_64-apple-darwin.tar.gz"
      sha256 "062e758a4b62dce938aaad31b3dc77e4e6b5ae0ef981f6d63e3675ed87856064"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.19.0/castle-0.19.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d6b1ed636ae6cbd6e7d7f22fca49fe8edefeaef0702688161f2f985f956418b7"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.19.0/castle-0.19.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4b092979e222846890e76be210deb0c3b01258df998a305be3ad32e1fd7de510"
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
