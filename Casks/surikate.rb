cask "surikate" do
  version "0.0.9"
  sha256 "d949c4ce29c4e5711b322b8b12c8e1ae8f393e7936dbc4650c2dbc5c8cb5709c"

  url "https://github.com/uusuri/homebrew-lean/releases/download/v0.0.9/Surikate-0.0.9.zip"
  name "Surikate"
  desc "Quieter Firefox-based browser"
  homepage "https://github.com/uusuri/Surikate"

  app "Surikate.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Surikate.app"], must_succeed: false
  end
end
