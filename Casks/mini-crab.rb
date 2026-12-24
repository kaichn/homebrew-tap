cask "mini-crab" do
  version "1.0.0"
  sha256 "e20bbc5689329bce5ce20eadd7c7bf13100190223c03606e19da7efc2341da25"

  url "https://github.com/kaichn/mini-crab/releases/download/v#{version}/MiniCrab-#{version}-macos.zip"
  name "Mini Crab"
  desc "Claude Code limits in the menu bar, with Clawd"
  homepage "https://github.com/kaichn/mini-crab"

  depends_on macos: ">= :sonoma"

  app "Mini Crab.app"

  uninstall quit: "io.github.kaichn.minicrab"

  zap trash: [
    "~/Library/Application Support/MiniCrab",
    "~/Library/Logs/MiniCrab.log",
    "~/Library/Preferences/io.github.kaichn.minicrab.plist",
  ]

  caveats <<~EOS
    Mini Crab is not notarized yet. The first time, macOS blocks it:
    open System Settings > Privacy & Security and choose Open Anyway.
  EOS
end
