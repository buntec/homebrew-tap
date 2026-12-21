class Castle < Formula
  desc "Self-hosted content-addressed archive for immutable personal files"
  homepage "https://github.com/buntec/castle"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.17.0/castle-0.17.0-aarch64-apple-darwin.tar.gz"
      sha256 "a1c703053297942f465c555d7846995d38b53bdadc08b339d62c6b9478ac6dfc"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.17.0/castle-0.17.0-x86_64-apple-darwin.tar.gz"
      sha256 "97f3710691c11739fc71ee1db6d0d69e078d9ac80dfcbe8a4cdc3f0b337dbb1d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.17.0/castle-0.17.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "61a9ddd97f4d7fb50426b3600497a23265fee5891f18f23052ebe75e9c3c13b5"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.17.0/castle-0.17.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d63d878538ace93021610fe7d01b4de7e5ec0b100ac97093eb817f5a82571643"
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
