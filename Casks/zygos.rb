cask "zygos" do
  version "0.3.0"

  on_arm do
    sha256 "b3dba16eb66f5b852c0fa1ca42b098942bf66250fbd5a63ede8bd8031e5a718b"

    url "https://github.com/heptau/zygos/releases/download/v#{version}/Zygos-macOS-arm64.zip"
  end
  on_intel do
    sha256 "6d572b11fd402920a8751dd68a24d3ab868fa89732cb29815aac83c35016c6f0"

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
