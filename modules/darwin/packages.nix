{lib, ...}: {
  imports = lib.imports ["nixos/packages"];

  homebrew = {
    taps = ["nolight132/tap"];

    brews = [
      "bitwarden-cli"
      "cmake"
      "coreutils"
      "dive"
      "gh"
      "httpie"
      "mas"
      "mise"

      # newer version of CLIs present in MacOS
      "less"
      "openssh"

      {
        name = "syncthing";
        restart_service = "changed";
      }
    ];

    casks = [
      "ghostty"
      "helium-browser"
      "macmediakeyforwarder"
      "monitorcontrol"
      "notion"
      "obsidian"
      "openlogi"
      "orbstack"
      "tinycast"
      "nolight132/tap/sonora"
      "zed"

      # AI
      "claude-code@latest"
      "claude"
      "codex"
      "chatgpt"
    ];

    masApps = {
      Bitwarden = 1352778147;
      "Home Assistant" = 1099568401;
    };
  };
}
