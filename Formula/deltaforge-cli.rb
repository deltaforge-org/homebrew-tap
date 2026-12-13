class DeltaforgeCli < Formula
  desc "Query Delta Lake and Apache Iceberg in place from the terminal, no cluster"
  homepage "https://deltaforge.org"
  version "1.7.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/deltaforge-org/delta-forge/releases/download/v1.7.0/deltaforge-cli-1.7.0-macos-arm64.tar.gz"
      sha256 "116254bcb4b9768c3353fe615a9e76019bd09fc0f17729ddc9a1dc29b3feda29"
    end
    on_intel do
      url "https://github.com/deltaforge-org/delta-forge/releases/download/v1.7.0/deltaforge-cli-1.7.0-macos-x64.tar.gz"
      sha256 "e68a5a655cc91242a5c138b74ec3b726998a0cb99a87b453d9779e4484ae0e26"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/deltaforge-org/delta-forge/releases/download/v1.7.0/deltaforge-cli-1.7.0-linux-arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
    on_intel do
      url "https://github.com/deltaforge-org/delta-forge/releases/download/v1.7.0/deltaforge-cli-1.7.0-linux-x64.tar.gz"
      sha256 "8bd823678efb64b89f432a3a62c5649688282eed20b0c278305986f818fbb11a"
    end
  end

  def install
    bin.install "deltaforge-cli"
  end

  test do
    assert_match "deltaforge", shell_output("#{bin}/deltaforge-cli --version 2>&1", 0..1)
  end
end
