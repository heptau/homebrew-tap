cask "zygos" do
  version "0.2.0"

  on_arm do
    sha256 "579a5bad74c353c233325bad79d5ef206ec756f20fe7ad407390be8fbf857024"

    url "https://github.com/heptau/zygos/releases/download/v#{version}/Zygos-macOS-arm64.zip"
  end
  on_intel do
    sha256 "b1e134cc208e1acfecadfadead1d8013f5c00b58fe7528dfb21dab3935276c36"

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
