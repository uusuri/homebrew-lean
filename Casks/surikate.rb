cask "surikate" do
  version "0.0.10"
  sha256 "3514e29056867bb45b7621de51e3ab3e21472c0684a94af052ac276e91f5762d"

  url "https://github.com/uusuri/homebrew-lean/releases/download/v0.0.10/Surikate-0.0.10.zip"
  name "Surikate"
  desc "Quieter Firefox-based browser"
  homepage "https://github.com/uusuri/Surikate"

  app "Surikate.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Surikate.app"], must_succeed: false
  end
end
