class Castle < Formula
  desc "Self-hosted content-addressed archive for immutable personal files"
  homepage "https://github.com/buntec/castle"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.8.0/castle-0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "61f99708f3173af37d08b01d2ce0a26314dc354f6c36c8144163fc1aecc24244"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.8.0/castle-0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "8bd85773833ef4233c93813bd97a187fc3faadf5dabdab74dc11c3d6680dcc57"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.8.0/castle-0.8.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9ab82c658309a11b088f49c2349fcd42b0a249784143e40523ae719bed3cb519"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.8.0/castle-0.8.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9906a6b779913e9b107966a0d5a5e5023ff8178a491b251db604fb887f3d0694"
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
