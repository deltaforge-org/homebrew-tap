class DeltaforgeCli < Formula
  desc "Automate file imports and SQL workflows on Delta Lake"
  homepage "https://deltaforge.org"
  version "1.8.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/deltaforge-org/delta-forge/releases/download/v1.8.0/deltaforge-cli-1.8.0-macos-arm64.tar.gz"
      sha256 "63712d6da74da10ecde7fafad4b5620e440ab900a68e19507d8562fa0e8f4370"
    end
    on_intel do
      url "https://github.com/deltaforge-org/delta-forge/releases/download/v1.8.0/deltaforge-cli-1.8.0-macos-x64.tar.gz"
      sha256 "b246dbd84ce8a43fc24d22901a30da7e235fdc6b5e6bd830f42e56197303e394"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/deltaforge-org/delta-forge/releases/download/v1.8.0/deltaforge-cli-1.8.0-linux-arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
    on_intel do
      url "https://github.com/deltaforge-org/delta-forge/releases/download/v1.8.0/deltaforge-cli-1.8.0-linux-x64.tar.gz"
      sha256 "2fac002233b7e068c6d57ce47f180df7f76c8c87f813d1008bf4341ce384ed54"
    end
  end

  def install
    bin.install "deltaforge-cli"
  end

  test do
    assert_match "deltaforge", shell_output("#{bin}/deltaforge-cli --version 2>&1", 0..1)
  end
end
