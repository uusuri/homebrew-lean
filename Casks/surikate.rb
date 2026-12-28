cask "surikate" do
  version "0.0.22"
  sha256 "e1412bf778971ce826230c12838ccdf273d7053b3c7b55a3a9134f73d2892009"

  url "https://github.com/uusuri/homebrew-lean/releases/download/v0.0.22/Surikate-0.0.22.zip"
  name "Surikate"
  desc "Quieter Firefox-based browser"
  homepage "https://github.com/uusuri/Surikate"

  app "Surikate.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Surikate.app"], must_succeed: false
  end
end
