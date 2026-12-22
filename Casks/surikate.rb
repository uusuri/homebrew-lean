cask "surikate" do
  version "0.0.16"
  sha256 "9442c646321a9ebdfc2cc69ec3a56ee77f6d38187e882f9a5b733813ce3e6e4d"

  url "https://github.com/uusuri/homebrew-lean/releases/download/v0.0.16/Surikate-0.0.16.zip"
  name "Surikate"
  desc "Quieter Firefox-based browser"
  homepage "https://github.com/uusuri/Surikate"

  app "Surikate.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Surikate.app"], must_succeed: false
  end
end
