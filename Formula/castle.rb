class Castle < Formula
  desc "Self-hosted content-addressed archive for immutable personal files"
  homepage "https://github.com/buntec/castle"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.6.0/castle-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "36c5b73992456f436113334b7749c79e245231a0e7dda17a71ad8ba3fee20aec"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.6.0/castle-0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "a0b2cbbfc7d13bbeb0ea75f7065e926eb2a037ac9e2e54d68cfbced99824307c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.6.0/castle-0.6.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4b115949ae634b2cdfbf8a3614a4d48681808b02a93b691f9d1998d760a4e774"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.6.0/castle-0.6.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "99b9a6c8a329880c0ac0345471de64e54b5c33f6a1612444834e11b986939bb9"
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
