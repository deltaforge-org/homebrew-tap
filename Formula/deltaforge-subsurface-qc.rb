class DeltaforgeSubsurfaceQc < Formula
  desc "Catch bad subsurface deliveries: QC for LAS, DLIS, SEG-Y and 20 more formats"
  homepage "https://github.com/deltaforge-org/subsurface-qc"
  version "1.2.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/deltaforge-org/subsurface-qc/releases/download/v1.2.0/subsurface-qc-1.2.0-macos-arm64.tar.gz"
      sha256 "d29734cec183ac7251e34df47f06d0d7bdf480ca1b44b67084659d3748f1aad2"
    end
    on_intel do
      url "https://github.com/deltaforge-org/subsurface-qc/releases/download/v1.2.0/subsurface-qc-1.2.0-macos-x64.tar.gz"
      sha256 "6fe2a149d48a4c3c62401118d598b1bbca57215c63b514fdc052994910762151"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/deltaforge-org/subsurface-qc/releases/download/v1.2.0/subsurface-qc-1.2.0-linux-x64.tar.gz"
      sha256 "4aa5e6e6559bb3b8427f9c7d68e07d2f4fd738088fef11caf8fcb8cc6dcc0734"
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
