class DeltaforgeSubsurfaceQc < Formula
  desc "Check subsurface data for free before accepting a delivery"
  homepage "https://github.com/deltaforge-org/subsurface-qc"
  version "1.8.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/deltaforge-org/subsurface-qc/releases/download/v1.8.0/subsurface-qc-1.8.0-macos-arm64.tar.gz"
      sha256 "e14678ecb2dbf548c5b95b98e904342679c2b637ff6b289417456f2911c46135"
    end
    on_intel do
      url "https://github.com/deltaforge-org/subsurface-qc/releases/download/v1.8.0/subsurface-qc-1.8.0-macos-x64.tar.gz"
      sha256 "f94ce1c91f59b6add2eab1c8f6f3bd5fb342cc764eada2b40b9f8c1e4986ff9b"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/deltaforge-org/subsurface-qc/releases/download/v1.8.0/subsurface-qc-1.8.0-linux-x64.tar.gz"
      sha256 "cb1bd59c1273aaab943695cf9db180f84cfeec1c75fd7750f7497e57bb4d0f02"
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
