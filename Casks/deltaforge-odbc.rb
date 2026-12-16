cask "deltaforge-odbc" do
  version "1.8.0"
  sha256 "d18fbc95e83f2a826d09527380b5629de2d5bdff31ffc0c09089707efd2b8210"
  url "https://github.com/deltaforge-org/delta-forge-odbc/releases/download/v1.8.0/deltaforge-odbc-1.8.0-macos-universal.pkg"
  name "DeltaForge ODBC Driver"
  desc "Refresh reports from Delta Lake and Iceberg without a second database"
  homepage "https://deltaforge.org/odbc"
  pkg "deltaforge-odbc-1.8.0-macos-universal.pkg"
  uninstall pkgutil: "org.deltaforge.odbc"
end
