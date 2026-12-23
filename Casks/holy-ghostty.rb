cask "holy-ghostty" do
  version "1.1.2"
  sha256 "993497771958c146d7e61e6f44091bd01106f702fbf6acd2e3fea9539a0e4876"

  url "https://github.com/ovachiever/holy-ghostty/releases/download/v#{version}/Holy-Ghostty-#{version}.dmg"
  name "Holy Ghostty"
  desc "Native macOS workspace for steering cross-lab AI coding agents"
  homepage "https://github.com/ovachiever/holy-ghostty"

  depends_on macos: :sequoia
  depends_on formula: "tmux"
  depends_on formula: "ovachiever/tap/agent-do"

  app "Holy Ghostty.app"

  zap trash: [
    "~/Library/Application Support/Holy Ghostty",
    "~/Library/Application Support/org.holyghostty.app",
    "~/Library/Preferences/org.holyghostty.app.plist",
  ]
end
