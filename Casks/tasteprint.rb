cask "tasteprint" do
  version "0.3.3"
  sha256 "605eab3888362ceadb79658e66b91022cd8cc68599785524e2471d2c6966f119"

  url "https://github.com/diip3sh/homebrew-tap/releases/download/tasteprint-#{version}/Tasteprint-#{version}.zip"
  name "Tasteprint"
  desc "Keeps design inspiration and shares it with AI agents"
  homepage "https://github.com/diip3sh/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Tasteprint.app"

  # Tasteprint is not notarised. macOS would block it as long as it carries the mark of a download.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Tasteprint.app"]
  end

  uninstall quit: "local.tasteprint"

  caveats <<~EOS
    Tasteprint is not notarised by Apple, so Apple has not checked it for malware.
    This install removed the download mark so that it opens. It ran:
      xattr -dr com.apple.quarantine #{appdir}/Tasteprint.app

    Open Tasteprint from Applications. Then copy a link in any app and press Shift-Command-K.

    To let Claude Code use what you save:
      claude mcp add --scope user tasteprint -- #{appdir}/Tasteprint.app/Contents/MacOS/tasteprint mcp
  EOS
end
