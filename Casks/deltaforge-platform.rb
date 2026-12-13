cask "deltaforge-platform" do
  version "1.7.0"

  on_arm do
    url "https://github.com/deltaforge-org/delta-forge/releases/download/v1.7.0/deltaforge-1.7.0-macos-arm64.dmg"
    sha256 "6949a89caa521be886a29e00bfc2de84408b180ef5d342706ecde13e5f050c55"
  end
  on_intel do
    url "https://github.com/deltaforge-org/delta-forge/releases/download/v1.7.0/deltaforge-1.7.0-macos-x64.dmg"
    sha256 "7ddd1c68c799bca095353a9871a4daa76b7dd046103fb62ffb944c24fbf664c1"
  end

  name "DeltaForge Platform"
  desc "Delta Lake and Iceberg platform: run SQL, pipelines, Cypher graphs"
  homepage "https://deltaforge.org"

  app "DeltaForge.app"

  zap trash: [
    "~/Library/Application Support/delta-forge",
    "~/Library/Preferences/org.deltaforge.plist",
    "~/Library/Caches/org.deltaforge",
  ]
end
