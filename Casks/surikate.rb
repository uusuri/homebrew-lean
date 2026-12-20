cask "surikate" do
  version "0.0.12"
  sha256 "818b18046abe7c52103fc381f7c919e6a83072d6caf92a018b57093fb56fadf9"

  url "https://github.com/uusuri/homebrew-lean/releases/download/v0.0.12/Surikate-0.0.12.zip"
  name "Surikate"
  desc "Quieter Firefox-based browser"
  homepage "https://github.com/uusuri/Surikate"

  app "Surikate.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Surikate.app"], must_succeed: false
  end
end
