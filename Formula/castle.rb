class Castle < Formula
  desc "Self-hosted content-addressed archive for immutable personal files"
  homepage "https://github.com/buntec/castle"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.18.0/castle-0.18.0-aarch64-apple-darwin.tar.gz"
      sha256 "7836bc47a6a50b7f9abbab8c4840712b39a4fd40eb518e043bbe5913f76c49c9"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.18.0/castle-0.18.0-x86_64-apple-darwin.tar.gz"
      sha256 "d4b75b2fc870f0ce36e26a6f4d664528567c6f16ab2fc9147ab184416001b93d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.18.0/castle-0.18.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2086ce125852a3cc26113636a4838821b8176f197c69ef6a01f837ee71eb0fb4"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.18.0/castle-0.18.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "155a8f889ff20cd55443f79c12a25fd33d150dd1f77ca96a0ceda1a393e5429b"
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
