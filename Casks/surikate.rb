cask "surikate" do
  version "0.0.8"
  sha256 "eb7a349e51dd4df4a34d2a6ba769a5865906f5dddde08c753b2b4031fd5c0b44"

  url "https://github.com/uusuri/homebrew-lean/releases/download/v0.0.8/Surikate-0.0.8.zip"
  name "Surikate"
  desc "Quieter Firefox-based browser"
  homepage "https://github.com/uusuri/Surikate"

  app "Surikate.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Surikate.app"], must_succeed: false
  end
end
