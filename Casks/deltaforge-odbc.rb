cask "deltaforge-odbc" do
  version "1.7.0"
  sha256 "2ef4c0e23d2fe168b33684951db902e7c68d65f9fc20a5d4eabffdf90b8e00a9"
  url "https://github.com/deltaforge-org/delta-forge-odbc/releases/download/v1.7.0/deltaforge-odbc-1.7.0-macos-universal.pkg"
  name "DeltaForge ODBC Driver"
  desc "ODBC 3.80 driver for DeltaForge Delta Lake and Iceberg tables"
  homepage "https://deltaforge.org/odbc"
  pkg "deltaforge-odbc-1.7.0-macos-universal.pkg"
  uninstall pkgutil: "org.deltaforge.odbc"
end
