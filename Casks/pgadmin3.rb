cask "pgadmin3" do
  version "2026.12.30"
  name "pgAdmin III"
  desc "Native PostgreSQL administration GUI (community fork of pgAdmin III)"
  homepage "https://github.com/heptau/pgadmin3"

  depends_on arch: :arm64
  depends_on macos: :monterey

  url "https://github.com/heptau/pgadmin3/releases/download/v#{version}/pgAdmin3-#{version}-macos-arm64.zip"
  sha256 "c6cc652c7fed868a2be4e7e18ddfe8afd111209b659756fc4d06ed6cb446d400"

  app "pgAdmin III.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-r", "-d", "com.apple.quarantine", "{{appdir}}/pgAdmin III.app"]
  end

  zap trash: [
    "~/Library/Preferences/postgresql",
  ]
end
