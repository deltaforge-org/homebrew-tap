cask "deltaforge-adbc" do
  version "1.7.0"
  sha256 "d8fc56b33ab27b85724e9fbeefdb3696c80e13e565846cac77b883a9a96457fa"
  url "https://github.com/deltaforge-org/delta-forge-adbc/releases/download/v1.7.0/deltaforge-adbc-1.7.0-macos-arm64.pkg"
  name "DeltaForge ADBC Driver"
  desc "ADBC Arrow-native driver for DeltaForge Delta Lake and Iceberg tables"
  homepage "https://deltaforge.org/adbc"
  pkg "deltaforge-adbc-1.7.0-macos-arm64.pkg"
  uninstall pkgutil: "org.deltaforge.adbc"
end
