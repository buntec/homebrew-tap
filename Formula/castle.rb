class Castle < Formula
  desc "Self-hosted content-addressed archive for immutable personal files"
  homepage "https://github.com/buntec/castle"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.21.0/castle-0.21.0-aarch64-apple-darwin.tar.gz"
      sha256 "a418b1195f37d4348ee5330689c2560bc47ef6b5e2411512685532bec7309da7"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.21.0/castle-0.21.0-x86_64-apple-darwin.tar.gz"
      sha256 "8574f9a1895ffe0a062457c9517c1178f47be3ba88b7b010c8b60212d1426b65"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.21.0/castle-0.21.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e60dbf1c7a31ae7815477c6277ef7aba2fe6fd08cd377d7ba5cc99b65af768e4"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.21.0/castle-0.21.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e20b48333a1a1a8838d106cc3361b60c98c08675c55a47d1c96277ca8cfaa1f0"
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
