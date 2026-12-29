cask "surikate" do
  version "0.0.24"
  sha256 "5f62e784db697ff056f8a38e1a1135d0124c587b957f16f2d26ec3bf84baf73d"

  url "https://github.com/uusuri/homebrew-lean/releases/download/v0.0.24/Surikate-0.0.24.zip"
  name "Surikate"
  desc "Quieter Firefox-based browser"
  homepage "https://github.com/uusuri/Surikate"

  app "Surikate.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Surikate.app"], must_succeed: false
  end
end
