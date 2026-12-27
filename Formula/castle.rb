class Castle < Formula
  desc "Self-hosted content-addressed archive for immutable personal files"
  homepage "https://github.com/buntec/castle"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.17.1/castle-0.17.1-aarch64-apple-darwin.tar.gz"
      sha256 "028b0045324fcd41a9f6a41fed16dcc7a8723c96b38969c78c50c6e3070ee956"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.17.1/castle-0.17.1-x86_64-apple-darwin.tar.gz"
      sha256 "b88a106ff3938e7b0f37db5135253e53189475827f674c9b3bdf2c1e669ecaa8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.17.1/castle-0.17.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7d97312b4be7f3a05f6b27aa2ae25bac8393d60f95e7e44dafe76c99b1996a80"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.17.1/castle-0.17.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c03d39baf0fed77eb995086e1da902bee2f59e08ba039fc2b0309bfc6a816d6d"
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
