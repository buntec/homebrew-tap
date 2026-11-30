class Castle < Formula
  desc "Self-hosted content-addressed archive for immutable personal files"
  homepage "https://github.com/buntec/castle"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.1.0/castle-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "fee23662461c1cebd33efb7e82b59eda6380716da6ac2c6c27d873319d07598d"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.1.0/castle-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "5fe607063daf6a4585cefd897e9b9c284949eb5e802e0ecd7da44bb188bd2672"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.1.0/castle-0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5c1eca29249a929dea7b9b43e5861f11e663b1b46cbc45fdf234bcf584c15bc3"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.1.0/castle-0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5cce86090a065ee0c7f2d0c79e7347ce02e50c745d6a3add4c0dab0fd558dd07"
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
