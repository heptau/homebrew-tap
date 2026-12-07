cask "zygos" do
  version "0.4.0"

  on_arm do
    sha256 "266a5d775279b3786d8aaf352ddedfb126e77d95356bca3c0bb4462eb948a62d"

    url "https://github.com/heptau/zygos/releases/download/v#{version}/Zygos-macOS-arm64.zip"
  end
  on_intel do
    sha256 "517bfb71f28b005902f8bfd8425450a5ca00091c6acaceb58174da138f964b7e"

    url "https://github.com/heptau/zygos/releases/download/v#{version}/Zygos-macOS-x64.zip"
  end

  name "Zygos"
  desc "Local monitor of Bluetooth smart scales with export for AI agents"
  homepage "https://zygos.80.cz/"

  depends_on macos: :ventura

  app "Zygos.app"
  # The same program is the command line tool: zygos import, zygos persons, zygos mcp ...
  binary "#{appdir}/Zygos.app/Contents/MacOS/Zygos", target: "zygos"

  postflight_steps do
    set_permissions "Zygos.app", "755", base: :appdir

    # The app is not notarized; without this Gatekeeper refuses to open the downloaded app.
    run "/usr/bin/xattr",
        args: ["-r", "-d", "com.apple.quarantine", "{{appdir}}/Zygos.app"]
  end

  uninstall quit: "cz.80.zygos"

  # Bundle ID is "cz.80.zygos". The app is sandboxed, so its data (the database)
  # lives in the container; zapping removes it for good.
  zap trash: [
    "~/Library/Caches/cz.80.zygos",
    "~/Library/Containers/cz.80.zygos",
    "~/Library/Preferences/cz.80.zygos.plist",
    "~/Library/Saved Application State/cz.80.zygos.savedState",
    "~/Library/WebKit/cz.80.zygos",
  ]

  caveats do
    <<~EOS
      Zygos listens to the Bluetooth broadcasts of your scale: allow Bluetooth for
      it when macOS asks. Your data stay on this Mac, in the app's sandbox container.

      The command line tool is linked as "zygos" (zygos import, zygos persons, zygos mcp).
      MCP configuration for AI agents: see Import in the app or https://zygos.80.cz/en/import.html
    EOS
  end
end
