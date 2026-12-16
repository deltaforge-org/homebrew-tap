cask "deltaforge-platform" do
  version "1.8.0"

  on_arm do
    url "https://github.com/deltaforge-org/delta-forge/releases/download/v1.8.0/deltaforge-1.8.0-macos-arm64.dmg"
    sha256 "8a157c7e1429f2fd8d3bae9a7e66846858a26d0f56043ff5657b631212e390dd"
  end
  on_intel do
    url "https://github.com/deltaforge-org/delta-forge/releases/download/v1.8.0/deltaforge-1.8.0-macos-x64.dmg"
    sha256 "83db9504ac8f3ad65dfce573dc45ce82c246319b5f517eb78f209fdd0c0d75b0"
  end

  name "DeltaForge Platform"
  desc "Turn files into Delta tables for SQL, graphs and reporting"
  homepage "https://deltaforge.org"

  app "DeltaForge.app"

  zap trash: [
    "~/Library/Application Support/delta-forge",
    "~/Library/Preferences/org.deltaforge.plist",
    "~/Library/Caches/org.deltaforge",
  ]
end
