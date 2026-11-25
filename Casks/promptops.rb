cask "promptops" do
  arch arm: "arm64", intel: "x64"

  version "2.2.9"
  sha256 arm:   "9e8aa4212de6200c47c7e67b0b415fc295a1ecbe4f9e923c1e776e6ba1fff7ab",
         intel: "2405b0587339f7e09fbb7b4dbe3b35c9a9dc885d23b604d958853815dcd58535"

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
