class Castle < Formula
  desc "Self-hosted content-addressed archive for immutable personal files"
  homepage "https://github.com/buntec/castle"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.5.0/castle-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "572493464eacf88c63499e9bb8334d7f284c9a91b60790a7b9e8901fbdeeb071"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.5.0/castle-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "4ee51067b0f7c920bbd55b47f3dcbf3b37ee9d4924fd0b9528061744d9324783"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.5.0/castle-0.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "697c14546e545fa81c5c31ec2d386c816c89f1e34aadd8eedbdbf6f4c6c85c9b"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.5.0/castle-0.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6cfa208a454aadf2c7ac86bca013c7d021816d2c6992fb27e2cbd79d75dee92f"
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
