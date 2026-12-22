cask "pgarachne-app" do
  version "3.2.1"
  name "PgArachne"
  desc "GUI wrapper for PgArachne"
  homepage "https://www.pgarachne.com/"

  on_arm do
    url "https://github.com/heptau/pgarachne/releases/download/v#{version}/pgarachne-macos-arm64-app.zip"
    sha256 "d024bd3c91eca948a18c464881dc0f4c3be41e0c00f896344f8e8ba732ab1e6e"
  end

  on_intel do
    url "https://github.com/heptau/pgarachne/releases/download/v#{version}/pgarachne-macos-amd64-app.zip"
    sha256 "63526d0b3e5b18c8ff1a546bacdea4cb590a696cf91807e9086d6e1c05f4efbe"
  end

  app "PgArachne.app"
end
