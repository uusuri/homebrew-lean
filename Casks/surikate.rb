cask "surikate" do
  version "0.0.18"
  sha256 "1c20e20f09467fd1b268355714a4ae3fef6734c912542d756284f8a37493d492"

  url "https://github.com/uusuri/homebrew-lean/releases/download/v0.0.18/Surikate-0.0.18.zip"
  name "Surikate"
  desc "Quieter Firefox-based browser"
  homepage "https://github.com/uusuri/Surikate"

  app "Surikate.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Surikate.app"], must_succeed: false
  end
end
