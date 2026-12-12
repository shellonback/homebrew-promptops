cask "promptops" do
  arch arm: "arm64", intel: "x64"

  version "2.2.11"
  sha256 arm:   "56ab2402ea914dcda4b407dd1d6555a729e7bfc367d84e6042bd731b959d74c0",
         intel: "8e5ab5d8f7524e3f2e7605f7608df71a506adb96a139bd4a30c52a5e35725125"

  url "https://github.com/shellonback/promptops/releases/download/v#{version}/PromptOps-Desktop-#{version}-#{arch}.dmg"
  name "PromptOps Desktop"
  desc "Desktop control plane for AI coding agents such as Claude Code and Codex"
  homepage "https://promptops.it/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "PromptOps Desktop.app"

  zap trash: [
    "~/Library/Application Support/it.promptops.desktop",
    "~/Library/Caches/it.promptops.desktop",
    "~/Library/Caches/it.promptops.desktop.ShipIt",
    "~/Library/HTTPStorages/it.promptops.desktop",
    "~/Library/Logs/it.promptops.desktop",
    "~/Library/Preferences/it.promptops.desktop.plist",
    "~/Library/Saved Application State/it.promptops.desktop.savedState",
    "~/Library/WebKit/it.promptops.desktop",
  ]
end
