class Fft < Formula
  desc "Single-user feed reader"
  homepage "https://github.com/buntec/food-for-thought"
  version "0.4.0"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "#{homepage}/releases/download/v#{version}/fft-v#{version}-macos-arm64.tar.gz"
      sha256 "2358cdaebfda74d2e5acc65cad2453a8bdd12175df0de5fa10469d5371fda072"
    end
    on_intel do
      url "#{homepage}/releases/download/v#{version}/fft-v#{version}-macos-x86_64.tar.gz"
      sha256 "6c83ffdcd3861d635516e3ed99cab6e722f57d05a9cc85df760ed662933e7da5"
    end
  end

  on_linux do
    on_arm do
      url "#{homepage}/releases/download/v#{version}/fft-v#{version}-linux-arm64.tar.gz"
      sha256 "e002eee9997c26c39c5155930260e398008056ffb5d699831918b6cf43b8225b"
    end
    on_intel do
      url "#{homepage}/releases/download/v#{version}/fft-v#{version}-linux-x86_64.tar.gz"
      sha256 "d56dc162d1d727be6798e82d6e9d09a22b15cf759e89de7c11e05895b3fb83ff"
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
