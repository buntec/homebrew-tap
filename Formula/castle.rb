class Castle < Formula
  desc "Self-hosted content-addressed archive for immutable personal files"
  homepage "https://github.com/buntec/castle"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.12.0/castle-0.12.0-aarch64-apple-darwin.tar.gz"
      sha256 "447ad21efffce7592c0671e3f29a31278a1f1a224c76efd6bed20ae944c8d574"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.12.0/castle-0.12.0-x86_64-apple-darwin.tar.gz"
      sha256 "a331ad05e59bbcf0967de5b87ca2b33dbab8bf496a877394f9e7df0782a25718"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.12.0/castle-0.12.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "dbf3b86986aeb7b388fa9b69319990a2446041b3f6a499379b99ac873fffa5b4"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.12.0/castle-0.12.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b7bb5fc2702dafecf52fecbf136b8f67194d6a8a652722465747fbe40fe97157"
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
