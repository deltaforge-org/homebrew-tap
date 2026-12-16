cask "deltaforge-adbc" do
  version "1.8.0"
  sha256 "4b8a583c8ca23d54f4af6637f07283b2bc997e10b3ca82467e86c429c8a4940d"
  url "https://github.com/deltaforge-org/delta-forge-adbc/releases/download/v1.8.0/deltaforge-adbc-1.8.0-macos-arm64.pkg"
  name "DeltaForge ADBC Driver"
  desc "Share Python results with SQL and Power BI users through Delta Lake"
  homepage "https://deltaforge.org/adbc"
  pkg "deltaforge-adbc-1.8.0-macos-arm64.pkg"
  uninstall pkgutil: "org.deltaforge.adbc"
end
