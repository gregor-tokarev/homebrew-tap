cask "g3code" do
  version "0.1.16"
  sha256 "cb24b3cf2ab626e7209e4841b581123e2253915a150b938a3ba2e65b91a84940"

  url "https://github.com/gregor-tokarev/g3code/releases/download/v#{version}/G3-Code-#{version}-macos-arm64.dmg"
  name "G3 Code"
  desc "Unofficial native Rust (GPUI) port of T3 Code for coding agents"
  homepage "https://github.com/gregor-tokarev/g3code"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "G3 Code.app"

  zap trash: "~/.g3code"
end
