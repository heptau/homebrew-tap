class PgProcrustes < Formula
  desc "Fast, flexible PostgreSQL SQL formatter"
  homepage "https://github.com/heptau/pg_procrustes"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/heptau/pg_procrustes/releases/download/v0.7.0/pg_procrustes-0.7.0-darwin-arm64.tar.gz"
      sha256 "87c217f9510979b39e8c638df0064317d05831d05af5ea8d27afbd1f1b8afa0f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/heptau/pg_procrustes/releases/download/v0.7.0/pg_procrustes-0.7.0-linux-arm64.tar.gz"
      sha256 "4632f14088e1c1f39f412f8d6837adbdcef9b91b12899b54ee01aa09a5f30708"
    end
    on_intel do
      url "https://github.com/heptau/pg_procrustes/releases/download/v0.7.0/pg_procrustes-0.7.0-linux-amd64.tar.gz"
      sha256 "2e127b90d57f7cb08f655ccab6e1517cf1828202ea0f2759fc5c45e55542551c"
    end
  end

  def install
    bin.install "pg_procrustes"
    #  in a config is looked up in ../share/pg_procrustes/templates next to the binary
    (share/"pg_procrustes").install "templates"
  end

  test do
    system bin/"pg_procrustes", "--version"
    assert_match "postgresql", shell_output("#{bin}/pg_procrustes --list-templates")
  end
end
