cask "envy" do
  version "1.3.1"
  sha256 "600b12517509369e68306eb78af2f592aedecafccc2fadc24736c679e48da7d5"

  url "https://github.com/joeystdio/envy/releases/download/v#{version}/Envy.dmg"
  name "Envy"
  desc "Environment variables and secrets manager for terminals and coding agents"
  homepage "https://github.com/joeystdio/envy"

  depends_on macos: ">= :sequoia"

  app "Envy.app"

  zap trash: [
    "~/.agents/skills/envy",
    "~/.claude/rules/envy.md",
    "~/.config/envy",
    "~/Library/Application Support/Envy",
    "~/Library/Preferences/dev.envy.Envy.plist",
  ]
end
