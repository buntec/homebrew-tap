class Fft < Formula
  desc "Single-user feed reader"
  homepage "https://github.com/buntec/food-for-thought"
  version "0.5.0"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "#{homepage}/releases/download/v#{version}/fft-v#{version}-macos-arm64.tar.gz"
      sha256 "5c5664d269b00c68e743e7674c5b8f0bec4faca9c7e61856a5f0fd3bd2db98a5"
    end
    on_intel do
      url "#{homepage}/releases/download/v#{version}/fft-v#{version}-macos-x86_64.tar.gz"
      sha256 "ff4288f4d2d68dbeb23ba14e9e8caac64db31d724c3828a198dcf712a7adfb47"
    end
  end

  on_linux do
    on_arm do
      url "#{homepage}/releases/download/v#{version}/fft-v#{version}-linux-arm64.tar.gz"
      sha256 "e17e07e279a32031069b1d232d7d6fe5454aad80d4ea47a094164d98e71891ef"
    end
    on_intel do
      url "#{homepage}/releases/download/v#{version}/fft-v#{version}-linux-x86_64.tar.gz"
      sha256 "952acfe9556ae039899ff1ffb402262a739078e73aca3c031881430274c88042"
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
