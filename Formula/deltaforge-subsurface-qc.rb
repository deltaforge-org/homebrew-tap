class DeltaforgeSubsurfaceQc < Formula
  desc "Check subsurface data for free before accepting a delivery"
  homepage "https://github.com/deltaforge-org/subsurface-qc"
  version "1.8.10"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/deltaforge-org/subsurface-qc/releases/download/v1.8.10/subsurface-qc-1.8.10-macos-arm64.tar.gz"
      sha256 "4196648a3d6405554357ebe93d545733fa0531865ebcec5be345ccfb8a99d8fc"
    end
    on_intel do
      url "https://github.com/deltaforge-org/subsurface-qc/releases/download/v1.8.10/subsurface-qc-1.8.10-macos-x64.tar.gz"
      sha256 "117a3dcb808bcf3992830fec85ddd7c663d762fca2de9abc8e57292a5b8430a8"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/deltaforge-org/subsurface-qc/releases/download/v1.8.10/subsurface-qc-1.8.10-linux-x64.tar.gz"
      sha256 "89dddd0aff87c3749c9bfd0183bf14b495c23591dcbfbe75f39c094dd7ca26fd"
    end
  end

  def install
    bin.install "ssqc"
    prefix.install "THIRD-PARTY-NOTICES.txt"
  end

  test do
    assert_match "ssqc #{version}", shell_output("#{bin}/ssqc --version")
  end
end
