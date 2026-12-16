class Castle < Formula
  desc "Self-hosted content-addressed archive for immutable personal files"
  homepage "https://github.com/buntec/castle"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.15.0/castle-0.15.0-aarch64-apple-darwin.tar.gz"
      sha256 "1d7f36b6529b1604da96e8373d21d9bb783daf52fe68ca973c7e6b53b44bfa3d"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.15.0/castle-0.15.0-x86_64-apple-darwin.tar.gz"
      sha256 "6d385635b651a3ec751b67858456012020f6866c01753bbb344ef65320b0237b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.15.0/castle-0.15.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b138e0de0c61027146f1dc3017ab92ba7d92d3b410fc2b328c27b7cf73477d4a"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.15.0/castle-0.15.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "11598af1c1a7f1840e5b418ac8745b18eef99718a98c2005c25e99356b7d6c07"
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
