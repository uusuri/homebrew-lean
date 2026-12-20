cask "surikate" do
  version "0.0.11"
  sha256 "8dd38286f137fb1d94de012175f0413a6edb130f5e9ee4f37b757dd2066559a3"

  url "https://github.com/uusuri/homebrew-lean/releases/download/v0.0.11/Surikate-0.0.11.zip"
  name "Surikate"
  desc "Quieter Firefox-based browser"
  homepage "https://github.com/uusuri/Surikate"

  app "Surikate.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Surikate.app"], must_succeed: false
  end
end
