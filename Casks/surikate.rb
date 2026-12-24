cask "surikate" do
  version "0.0.19"
  sha256 "349d783a2aefa16e98b1b879c5ebbb5ce5cd9deff544c6ad10a02f9b76c25893"

  url "https://github.com/uusuri/homebrew-lean/releases/download/v0.0.19/Surikate-0.0.19.zip"
  name "Surikate"
  desc "Quieter Firefox-based browser"
  homepage "https://github.com/uusuri/Surikate"

  app "Surikate.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Surikate.app"], must_succeed: false
  end
end
