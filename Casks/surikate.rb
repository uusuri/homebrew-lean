cask "surikate" do
  version "0.0.23"
  sha256 "c72d80ea167610f6ffb88d797a232df14f22abf60d25eed6dd424398e9cb0ad1"

  url "https://github.com/uusuri/homebrew-lean/releases/download/v0.0.23/Surikate-0.0.23.zip"
  name "Surikate"
  desc "Quieter Firefox-based browser"
  homepage "https://github.com/uusuri/Surikate"

  app "Surikate.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Surikate.app"], must_succeed: false
  end
end
