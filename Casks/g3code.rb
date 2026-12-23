cask "g3code" do
  version "0.1.15"
  sha256 "d6635a87e24c09d83c77de7ebdf24356196c8572b1c94932e91713116ea8a72b"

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
