cask "surikate" do
  version "0.0.15"
  sha256 "654398616d6c88ff4cacd76f5458776ab1b94df5fc0373180a94cc5957ff4b18"

  url "https://github.com/uusuri/homebrew-lean/releases/download/v0.0.15/Surikate-0.0.15.zip"
  name "Surikate"
  desc "Quieter Firefox-based browser"
  homepage "https://github.com/uusuri/Surikate"

  app "Surikate.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Surikate.app"], must_succeed: false
  end
end
