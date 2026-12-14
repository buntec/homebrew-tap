class Castle < Formula
  desc "Self-hosted content-addressed archive for immutable personal files"
  homepage "https://github.com/buntec/castle"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.11.0/castle-0.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "77d165b6dfced863d974af9486df5983d059cfc6f77249bb649250596205d046"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.11.0/castle-0.11.0-x86_64-apple-darwin.tar.gz"
      sha256 "36286d135f53f4d3ab3124e8ab1f274c25bc4eb7e22bb87ba91ab57ceab2deeb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.11.0/castle-0.11.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "29dc01ebb0fd1e31e52517e0d1c082eb4aa7456588ec5908a7f790b9929a2cd8"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.11.0/castle-0.11.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1aa5788c47aff56be206cb2d26f747c15b44247988c16ded6dbe3a495fbfa641"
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
