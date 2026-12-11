class Castle < Formula
  desc "Self-hosted content-addressed archive for immutable personal files"
  homepage "https://github.com/buntec/castle"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.9.0/castle-0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "d2d3f58f027028223ec391cd2f2dcbbf084a7b952df9f67894436b9b250ad063"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.9.0/castle-0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "bebecc794d9a40330c5203d1345b1e733debeaa5ade8a1f09afa1cc3dd98539d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.9.0/castle-0.9.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c6515cdf273474d71196f5d0e2967794469270f93dabcc24591eaa57f35ced6c"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.9.0/castle-0.9.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "214e1855e9791fbd2acc282ab60eda833bd138a438bbc3afa6d308988e7afca3"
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
