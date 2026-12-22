class PgAtropos < Formula
  desc "PostgreSQL custom-format dump splitter for GIT"
  homepage "https://github.com/heptau/pg_atropos"
  version "1.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/heptau/pg_atropos/releases/download/v1.2.0/pg_atropos-1.2.0-darwin-arm64.tar.gz"
      sha256 "a26087c64d89aefa6285b38d538b8fb6aff71b23fb8978a75833ac62770ab9b2"
    else
      url "https://github.com/heptau/pg_atropos/releases/download/v1.2.0/pg_atropos-1.2.0-darwin-amd64.tar.gz"
      sha256 "f1038c1eb4db1a5dba1e7760fb482ded37a5c9bf95e6a17a055c0ebc1b7fc7a3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/heptau/pg_atropos/releases/download/v1.2.0/pg_atropos-1.2.0-linux-arm64.tar.gz"
      sha256 "73765e5356b424bc5dc2e285dc2c4af7e9b7dc7dcd480b06198ba257abd31e9f"
    else
      url "https://github.com/heptau/pg_atropos/releases/download/v1.2.0/pg_atropos-1.2.0-linux-amd64.tar.gz"
      sha256 "00c65a6bb1eaa824e411fd401fecf4aa19ebd0c61bd224c31de79edb7d8a0137"
    end
  end

  def install
    bin.install "pg_atropos"
  end

  test do
    assert_match "version", shell_output("#{bin}/pg_atropos --help")
  end
end
