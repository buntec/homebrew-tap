class Castle < Formula
  desc "Self-hosted content-addressed archive for immutable personal files"
  homepage "https://github.com/buntec/castle"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.14.0/castle-0.14.0-aarch64-apple-darwin.tar.gz"
      sha256 "2c5a53973b2c68b4c1afb8afd53f5ff578cae24a8389a400bd527fb81f13ea68"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.14.0/castle-0.14.0-x86_64-apple-darwin.tar.gz"
      sha256 "4786a54bfbc8139850deb729a2051dde7c1963b554fb8be5aa1744a7d575de3e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/buntec/castle/releases/download/v0.14.0/castle-0.14.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d6d662fccc94b6da2dcf82edbc461eed76a3cbc5ee13af50cabefa663f34e2f8"
    end
    on_intel do
      url "https://github.com/buntec/castle/releases/download/v0.14.0/castle-0.14.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1db6ab5a5803c3ad737b7ce9e4a035a519eb509cdf67eab518a53bccc1468557"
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
