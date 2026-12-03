class Castle < Formula
  desc "Self-hosted content-addressed archive for immutable personal files"
  homepage "https://github.com/buntec/castle"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.4.0/castle-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "46c9f66d8e876801b37b9e441c24d78d6044dd80a39bbb1bc0c6de6c46ef5332"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.4.0/castle-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "26bd664d1e65bccfa38111c5c40e408592d838bc14a5ecda6b2efc9a70754627"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.4.0/castle-0.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "061cbf2716aee36664460a2d7b7bf98fc967be14e480a2ba8298c70501716236"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.4.0/castle-0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "62413586de0344aed1eaaa89f297d708b6f96303deecd9486c5afafeae512673"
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
