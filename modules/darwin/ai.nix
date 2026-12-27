# AI agent apps
{lib, ...}: let
  casks = [
    "claude-code@latest"
    "claude"
    "codex"
    "chatgpt"
  ];
in {
  homebrew.casks = casks;

  # Upgrade only the AI agent apps, --greedy also includes the self-updating ones
  environment.shellAliases.ai-upgrade = "brew update && brew upgrade --cask --greedy ${lib.concatStringsSep " " casks}";
}
