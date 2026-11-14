cask "promptops" do
  arch arm: "arm64", intel: "x64"

  version "2.2.7"
  sha256 arm:   "14d2858a035c60b5c5209ab1b57a7a9485989f46dc95e68fe85baeb17353eaef",
         intel: "3cdf1add0eb2f472c8546a3bb73a32cf2af2a608cba178ede866586564107288"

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
