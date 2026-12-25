cask "surikate" do
  version "0.0.20"
  sha256 "71700f45071b01140a7457d9128e576bd67c9f0fe9afe29f6eaff8d6d6fe1371"

  url "https://github.com/uusuri/homebrew-lean/releases/download/v0.0.20/Surikate-0.0.20.zip"
  name "Surikate"
  desc "Quieter Firefox-based browser"
  homepage "https://github.com/uusuri/Surikate"

  app "Surikate.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Surikate.app"], must_succeed: false
  end
end
