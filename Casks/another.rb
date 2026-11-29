cask "another" do
  arch arm: "aarch64", intel: "x64"

  version "1.0.1"
  sha256 arm:   "c35b8bfb937cadb5c83f5d901f06f32e8c2675274cded72cb1829c8556a02674",
         intel: "777779a6f6f8e81c76dd683c85f02b8e9682b7ba40b89dc07e6d4b7d63896aa4"

  url "https://github.com/Zfinix/another/releases/download/v#{version}/Another_#{version}_#{arch}.dmg"
  name "Another"
  desc "Mirror and control Android phones, with an MCP server for AI agents"
  homepage "https://github.com/Zfinix/another"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Another.app"
  binary "#{appdir}/Another.app/Contents/MacOS/another-cli", target: "another"

  zap trash: [
    "~/Library/Application Support/com.chizi.another",
    "~/Library/Caches/com.chizi.another",
    "~/Library/Preferences/com.chizi.another.plist",
    "~/Library/Saved Application State/com.chizi.another.savedState",
    "~/Library/WebKit/com.chizi.another",
  ]
end
