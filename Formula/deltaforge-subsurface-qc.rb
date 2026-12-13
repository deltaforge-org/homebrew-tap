class DeltaforgeSubsurfaceQc < Formula
  desc "Catch bad subsurface deliveries: QC for LAS, DLIS, SEG-Y and 20 more formats"
  homepage "https://github.com/deltaforge-org/subsurface-qc"
  version "1.7.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/deltaforge-org/subsurface-qc/releases/download/v1.7.0/subsurface-qc-1.7.0-macos-arm64.tar.gz"
      sha256 "77f44675923491776a7bed08fe0b207cd2e11c40a513af4b4216444572d38354"
    end
    on_intel do
      url "https://github.com/deltaforge-org/subsurface-qc/releases/download/v1.7.0/subsurface-qc-1.7.0-macos-x64.tar.gz"
      sha256 "e538f8e0b07bd19ced4fe87fc6923f94255cfb4ff41bb494d9f9a8d7596f7388"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/deltaforge-org/subsurface-qc/releases/download/v1.7.0/subsurface-qc-1.7.0-linux-x64.tar.gz"
      sha256 "0d8d9e1083042f944df85babd5fbe99ab245faefeae35fe6690c4a834453549a"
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
