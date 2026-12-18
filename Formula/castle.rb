class Castle < Formula
  desc "Self-hosted content-addressed archive for immutable personal files"
  homepage "https://github.com/buntec/castle"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.16.0/castle-0.16.0-aarch64-apple-darwin.tar.gz"
      sha256 "c6deec46d65412917676c211e02370c9e5c6b8494af1650980255febf8f03272"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.16.0/castle-0.16.0-x86_64-apple-darwin.tar.gz"
      sha256 "9e16ff1dec8f06606959e8389404d3874c6d08332802e4210101e25dbe93edd4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.16.0/castle-0.16.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3cf125dd9ce43976f5a035359778161b4b6ab814dce10dea4c06fe44c0ed0a74"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.16.0/castle-0.16.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b48a36d302af112b197d2ededa10bd30912decc67b0eafae6723a4c865124f3c"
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
