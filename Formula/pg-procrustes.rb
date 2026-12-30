class PgProcrustes < Formula
  desc "Fast, flexible PostgreSQL SQL formatter"
  homepage "https://github.com/heptau/pg_procrustes"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/heptau/pg_procrustes/releases/download/v0.8.0/pg_procrustes-0.8.0-darwin-arm64.tar.gz"
      sha256 "4c1b5fb022e7231c287d5be4969df51780e94196dbb8db00dbfe97942d0b18e4"
    end
    on_intel do
      url "https://github.com/heptau/pg_procrustes/releases/download/v0.8.0/pg_procrustes-0.8.0-darwin-amd64.tar.gz"
      sha256 "bf4ee3ccba02675b1bcba69946ec2e2f38659b46c2786962dae3d5e4629bc75f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/heptau/pg_procrustes/releases/download/v0.8.0/pg_procrustes-0.8.0-linux-arm64.tar.gz"
      sha256 "7447b42a448814615ee68c2f59c03db429a22f268194432f9444b84d2c9d7d9f"
    end
    on_intel do
      url "https://github.com/heptau/pg_procrustes/releases/download/v0.8.0/pg_procrustes-0.8.0-linux-amd64.tar.gz"
      sha256 "1c3cd2c7ecea2f80a610f375a7e9a8e000a59e63ec65642c176c44715cfede34"
    end
  end

  def install
    bin.install "pg_procrustes"
    # `template: name` in a config is looked up in ../share/pg_procrustes/templates next to the binary
    (share/"pg_procrustes").install "templates"
  end

  test do
    system bin/"pg_procrustes", "--version"
    assert_match "postgresql", shell_output("#{bin}/pg_procrustes --list-templates")
  end
end
