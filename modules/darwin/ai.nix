{lib, ...}: let
  casks = [
    "claude-code@latest"
    "claude"
    "codex"
    "chatgpt"
  ];
in {
  homebrew.casks = casks;

  environment.shellAliases.ai-upgrade = "brew update && brew upgrade --cask --greedy ${lib.concatStringsSep " " casks}";
}
