class PgProcrustes < Formula
  desc "Fast, flexible PostgreSQL SQL formatter"
  homepage "https://github.com/heptau/pg_procrustes"
  version "0.6.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/heptau/pg_procrustes/releases/download/v0.6.2/pg_procrustes-0.6.2-darwin-arm64.tar.gz"
      sha256 "50bc122b64c31444178536d981a47da9aae92f3f30806332267b4db153498a87"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/heptau/pg_procrustes/releases/download/v0.6.2/pg_procrustes-0.6.2-linux-arm64.tar.gz"
      sha256 "d1e979f398aaf0c00a178562ab4ac5654e9ec7066114aee8e1bc42910d73322e"
    end
    on_intel do
      url "https://github.com/heptau/pg_procrustes/releases/download/v0.6.2/pg_procrustes-0.6.2-linux-amd64.tar.gz"
      sha256 "e75f47c5fec7319f2d35c135059b977c75f3f840dafc3c47d111da3c90762041"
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
