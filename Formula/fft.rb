class Fft < Formula
  desc "Single-user feed reader"
  homepage "https://github.com/buntec/food-for-thought"
  version "0.3.0"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "#{homepage}/releases/download/v#{version}/fft-v#{version}-macos-arm64.tar.gz"
      sha256 "eee9c7f28fdda975eb2c4f211ba49027df53b4eb7865ec22128b9c24d63b4857"
    end
    on_intel do
      url "#{homepage}/releases/download/v#{version}/fft-v#{version}-macos-x86_64.tar.gz"
      sha256 "67a6d1bb0973b2f1d8a89c88322506a182e1bd1e43235aaf9d43a2bf86d53322"
    end
  end

  on_linux do
    on_arm do
      url "#{homepage}/releases/download/v#{version}/fft-v#{version}-linux-arm64.tar.gz"
      sha256 "3c36a8fc0976cee405e292301297e41675d00f2cb860df1ebd418cc55afe57f9"
    end
    on_intel do
      url "#{homepage}/releases/download/v#{version}/fft-v#{version}-linux-x86_64.tar.gz"
      sha256 "44ef79708641452a9856fd5906e0141a43195e05d81efd24d4a61ffa0f6aa8e1"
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
