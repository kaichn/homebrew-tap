cask "mini-crab" do
  version "1.3.0"
  sha256 "71cd0e02b6e6139ec4394e0b9a634bfe0caae02bde62f2462939d41e158370c6"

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
