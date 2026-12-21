class Fft < Formula
  desc "Single-user feed reader"
  homepage "https://github.com/buntec/food-for-thought"
  version "0.1.0"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "#{homepage}/releases/download/v#{version}/fft-v#{version}-macos-arm64.tar.gz"
      sha256 "4c42c0182bc6c41f7d091d2b2188942d710747300a0adda8d3089a65cc0d44b7"
    end
    on_intel do
      url "#{homepage}/releases/download/v#{version}/fft-v#{version}-macos-x86_64.tar.gz"
      sha256 "86ef5c28ff6e1038ce8baba6f5dd4f932e7066b1b66fd0dd3da8d89e477b4aa8"
    end
  end

  on_linux do
    on_arm do
      url "#{homepage}/releases/download/v#{version}/fft-v#{version}-linux-arm64.tar.gz"
      sha256 "86205083ac7e73f1338e81e379a625a4e07f791ea916731dad83a48b7bf8278c"
    end
    on_intel do
      url "#{homepage}/releases/download/v#{version}/fft-v#{version}-linux-x86_64.tar.gz"
      sha256 "5d628db0c40b80ec2b9a33edfbe52527961cc38129e1639fe86fd6ba3ff0a8a2"
    end
  end

  def install
    bin.install "fft"
    pkgshare.install "LICENSE", "THIRD-PARTY.txt", "COPYRIGHT-library.html"
  end

  test do
    assert_match "fft #{version} (", shell_output("#{bin}/fft --version")
  end
end
