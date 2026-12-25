cask "magpie" do
  version "0.1.0"
  sha256 "ef900c3ddef5d776f3fc853a367d2a2e2907441579e55d2cb945905eb46b7c41"

  url "https://github.com/diip3sh/homebrew-tap/releases/download/magpie-#{version}/Magpie-#{version}.zip"
  name "Magpie"
  desc "Keeps design inspiration and shares it with AI agents"
  homepage "https://github.com/diip3sh/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Magpie.app"

  # Magpie is not notarised. macOS would block it as long as it carries the mark of a download.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Magpie.app"]
  end

  uninstall quit: "local.magpie"

  caveats <<~EOS
    Magpie is not notarised by Apple, so Apple has not checked it for malware.
    This install removed the download mark so that it opens. It ran:
      xattr -dr com.apple.quarantine #{appdir}/Magpie.app

    Open Magpie from Applications. Then copy a link in any app and press Shift-Command-K.

    To let Claude Code use what you save:
      claude mcp add --scope user magpie -- #{appdir}/Magpie.app/Contents/MacOS/magpie mcp
  EOS
end
