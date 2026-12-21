cask "surikate" do
  version "0.0.13"
  sha256 "544b6556ec8e69b0b6ab34a699a5e2aaea68aabce3b2e15458ad14ff4cdb36e0"

  url "https://github.com/uusuri/homebrew-lean/releases/download/v0.0.13/Surikate-0.0.13.zip"
  name "Surikate"
  desc "Quieter Firefox-based browser"
  homepage "https://github.com/uusuri/Surikate"

  app "Surikate.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Surikate.app"], must_succeed: false
  end
end
