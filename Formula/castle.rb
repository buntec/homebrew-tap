class Castle < Formula
  desc "Self-hosted content-addressed archive for immutable personal files"
  homepage "https://github.com/buntec/castle"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.13.0/castle-0.13.0-aarch64-apple-darwin.tar.gz"
      sha256 "2c85fb70df9fe0bfb5563a8b33b7516665a17c37f1ec4cc6a38968d10eadff60"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.13.0/castle-0.13.0-x86_64-apple-darwin.tar.gz"
      sha256 "30610a6ef26acd4d8f63c871930364b16288613c0ed623cbbb0308426310a2ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.13.0/castle-0.13.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0ab273252045b0e1aa1df17b9d1c95ee011fe86d8c7e2fe39dde302a9edfb8e0"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.13.0/castle-0.13.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "42fc3fa144bf682b4f6a27a0f883b079c991dffe6791b24e596a59614504119f"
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
