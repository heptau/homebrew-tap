cask "pgarachne-app" do
  version "3.2.0"
  name "PgArachne"
  desc "GUI wrapper for PgArachne"
  homepage "https://www.pgarachne.com/"

  on_arm do
    url "https://github.com/heptau/pgarachne/releases/download/v#{version}/pgarachne-macos-arm64-app.zip"
    sha256 "006cda09fbf1c9077bd1b162b229f80539ec110a3a656c59cd6721242aa97654"
  end

  on_intel do
    url "https://github.com/heptau/pgarachne/releases/download/v#{version}/pgarachne-macos-amd64-app.zip"
    sha256 "38998e5382a963138951309e3450a9cd545c46f4c2cf856488ba71b0219c42ec"
  end

  app "PgArachne.app"
end
