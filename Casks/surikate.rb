cask "surikate" do
  version "0.0.21"
  sha256 "925bf91a117b2e3353de4c8d5e578f155685a2fffe755c9f746809253d888ac0"

  url "https://github.com/uusuri/homebrew-lean/releases/download/v0.0.21/Surikate-0.0.21.zip"
  name "Surikate"
  desc "Quieter Firefox-based browser"
  homepage "https://github.com/uusuri/Surikate"

  app "Surikate.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Surikate.app"], must_succeed: false
  end
end
