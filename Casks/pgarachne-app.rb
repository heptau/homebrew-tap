cask "pgarachne-app" do
  version "3.1.0"
  name "PgArachne"
  desc "GUI wrapper for PgArachne"
  homepage "https://www.pgarachne.com/"

  on_arm do
    url "https://github.com/heptau/pgarachne/releases/download/v#{version}/pgarachne-macos-arm64-app.zip"
    sha256 "018c4da0c306ba033d497f799a3e0151e4025caeb3a145dea6933515fc71aadb"
  end

  on_intel do
    url "https://github.com/heptau/pgarachne/releases/download/v#{version}/pgarachne-macos-amd64-app.zip"
    sha256 "4b1827d42afa37bd205bf59eca75a522e045dac1cbad5f678b7b343f5604b450"
  end

  app "PgArachne.app"
end
