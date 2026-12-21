cask "surikate" do
  version "0.0.14"
  sha256 "202d67e939a666e96dc4e72f72e2182aaa3b8ecc272caae73456d5ee5a1b2efe"

  url "https://github.com/uusuri/homebrew-lean/releases/download/v0.0.14/Surikate-0.0.14.zip"
  name "Surikate"
  desc "Quieter Firefox-based browser"
  homepage "https://github.com/uusuri/Surikate"

  app "Surikate.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Surikate.app"], must_succeed: false
  end
end
