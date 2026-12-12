class Castle < Formula
  desc "Self-hosted content-addressed archive for immutable personal files"
  homepage "https://github.com/buntec/castle"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.10.0/castle-0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "b2f1f6f62c1e0cc177c419909e3149d91eaf6ea20d26f85a7bf4536913470663"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.10.0/castle-0.10.0-x86_64-apple-darwin.tar.gz"
      sha256 "e51b28f7335b4e406ecf29e1502ecc953379a2697c9645d2e54d66609c7e0b33"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.10.0/castle-0.10.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6a07ee4b12d5e5cce7add9af8a0a8dbea308bbe6e5f86417007722afb5582611"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.10.0/castle-0.10.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "101759eb6a3cabe613d9079501843e5d6d06a4574bf5c817aecf07c226c433e9"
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
