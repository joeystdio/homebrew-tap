cask "envy" do
  version "1.3.0"
  sha256 "1997a358f9be86fe53f38a6b595aae1e9ea3d92c53080366c5def3103f0f8e30"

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
