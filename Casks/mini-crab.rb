cask "mini-crab" do
  version "1.1.0"
  sha256 "b72bd3b0e3a3edd848801bffb075d0ccba17264600ec60f5748a71fdedb0eea7"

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
