cask "holy-ghostty" do
  version "1.1.0"
  sha256 "7ea8cddd2bc147a30f08ab79147efdb5e4d15b9b76f29cd50151fa275d9324de"

  url "https://github.com/ovachiever/holy-ghostty/releases/download/v#{version}/Holy-Ghostty-#{version}.dmg"
  name "Holy Ghostty"
  desc "Native macOS workspace for steering cross-lab AI coding agents"
  homepage "https://github.com/ovachiever/holy-ghostty"

  depends_on macos: ">= :sequoia"
  depends_on formula: "tmux"
  depends_on formula: "ovachiever/tap/agent-do"

  app "Holy Ghostty.app"

  zap trash: [
    "~/Library/Application Support/Holy Ghostty",
    "~/Library/Application Support/org.holyghostty.app",
    "~/Library/Preferences/org.holyghostty.app.plist",
  ]
end
