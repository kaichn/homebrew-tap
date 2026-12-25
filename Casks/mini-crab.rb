cask "mini-crab" do
  version "1.2.0"
  sha256 "1d0ff67841d4a23502705538ce3cc6fd119030fdfbc8b5c0d0dc96632e197222"

  url "https://github.com/kaichn/mini-crab/releases/download/v#{version}/MiniCrab-#{version}-macos.zip"
  name "Mini Crab"
  desc "Claude Code limits in the menu bar, with Clawd"
  homepage "https://github.com/kaichn/mini-crab"

  depends_on macos: :sonoma

  app "Mini Crab.app"

  uninstall quit: "io.github.kaichn.minicrab"

  zap trash: [
    "~/Library/Application Support/MiniCrab",
    "~/Library/Logs/MiniCrab.log",
    "~/Library/Preferences/io.github.kaichn.minicrab.plist",
  ]
end
