class Fft < Formula
  desc "Single-user feed reader"
  homepage "https://github.com/buntec/food-for-thought"
  version "0.2.0"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "#{homepage}/releases/download/v#{version}/fft-v#{version}-macos-arm64.tar.gz"
      sha256 "13d688782f34b32120b214a35a7c1d8d5120f77f5163f785fd3f52e74d16b29b"
    end
    on_intel do
      url "#{homepage}/releases/download/v#{version}/fft-v#{version}-macos-x86_64.tar.gz"
      sha256 "ee5828d89d4b6a9b72caa02ac6472fc8b64507bb86bbdec64885e97cad5abe39"
    end
  end

  on_linux do
    on_arm do
      url "#{homepage}/releases/download/v#{version}/fft-v#{version}-linux-arm64.tar.gz"
      sha256 "e780b1a963e410a0a120e7ac9012587fb93d35b02dfa7efd9edb02c4784e01e7"
    end
    on_intel do
      url "#{homepage}/releases/download/v#{version}/fft-v#{version}-linux-x86_64.tar.gz"
      sha256 "8870de2e00791530b6ced9aca5c2c423f84631750647565c0a41925f79d05ce9"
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
