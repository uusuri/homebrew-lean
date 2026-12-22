cask "surikate" do
  version "0.0.17"
  sha256 "19a7c2779377a91461482cbeabe96a76cc0afd01e825c2eeb9a2df5a069b6e44"

  url "https://github.com/uusuri/homebrew-lean/releases/download/v0.0.17/Surikate-0.0.17.zip"
  name "Surikate"
  desc "Quieter Firefox-based browser"
  homepage "https://github.com/uusuri/Surikate"

  app "Surikate.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Surikate.app"], must_succeed: false
  end
end
