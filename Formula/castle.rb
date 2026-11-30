class Castle < Formula
  desc "Self-hosted content-addressed archive for immutable personal files"
  homepage "https://github.com/buntec/castle"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.1.1/castle-0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "f9951c1f2ea798bde3fa9b3d979d29d503fe46b55740456630460675436a293a"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.1.1/castle-0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "f63fb1a49df3777ac7b36e87466fb780316fee1cd5e02f92bece0c28420b997e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.1.1/castle-0.1.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fb615235f5fe05b4a3539f867c1b60f9b47f8c56343bc0ad167b57c2ead29ea8"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.1.1/castle-0.1.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "dedce1a5141b43ba1cc497385c06de366c23b0458bf172763b88c6464f2eed4a"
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
