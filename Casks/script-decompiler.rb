cask "script-decompiler" do
  version "1.3.0"
  sha256 "51fc6083ae95dc0ee886619d6d2f234ee11f128bb63e2dfd0a45c59653960fbd"

  url "https://melomac.com/downloads/ScriptDecompiler-#{version}.zip"
  name "Script Decompiler"
  desc "Decompiler and disassembler for compiled AppleScript, also run-only"
  homepage "https://melomac.com/posts/introducing-osatool-and-the-script-decompiler-app/"

  livecheck do
    url "https://melomac.com/sparkle/osatool.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Script Decompiler.app"
  binary "#{appdir}/Script Decompiler.app/Contents/Helpers/osatool"

  # Homebrew has no `conflicts_with formula:` for casks, and would only skip the link.
  preflight_steps do
    if_path_exists "opt/osatool", base: :homebrew_prefix do
      run "/bin/echo", print_stdout: true, args: [
        "script-decompiler conflicts with the osatool formula. Run `brew uninstall --formula osatool` first.",
      ]
      run "/usr/bin/false"
    end
  end

  zap trash: [
    "~/Library/Application Scripts/4P9BYCTP5R.com.melomac.osatool",
    "~/Library/Application Scripts/com.melomac.osatool",
    "~/Library/Application Scripts/com.melomac.osatool.quicklook",
    "~/Library/Containers/com.melomac.osatool",
    "~/Library/Containers/com.melomac.osatool.quicklook",
    "~/Library/Group Containers/4P9BYCTP5R.com.melomac.osatool",
  ]
end
