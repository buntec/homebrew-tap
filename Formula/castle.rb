class Castle < Formula
  desc "Self-hosted content-addressed archive for immutable personal files"
  homepage "https://github.com/buntec/castle"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.2.0/castle-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "27cad0988cd0e6198ccab7bcfaf56a3573b03bcd344c49df25a29217f332590b"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.2.0/castle-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "9307b7deb5f426288b5e0e8feb1a63f3d089d0732e998f56a5e138bfa06a7460"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.2.0/castle-0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c3b94914ded9e69b023a6b4980a6f8285ecaee1b17f08d97027fdcd720d85ab4"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.2.0/castle-0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "92dc4b8b4e392423419a4caf2eedc3ee6b9decf4ad0280fc3466fbaa6864f27e"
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
