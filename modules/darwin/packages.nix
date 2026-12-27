{lib, ...}: {
  imports = lib.imports ["darwin/ai" "nixos/packages"];

  homebrew = {
    taps = [
      "nolight132/tap"
      "ShayanAbbas1/dbdelve"
    ];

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
      "cap"
      "ShayanAbbas1/dbdelve/dbdelve"
      "ghostty"
      "helium-browser"
      "keyboardcleantool"
      "macmediakeyforwarder"
      "monitorcontrol"
      "notion"
      "obsidian"
      "openlogi"
      "orbstack"
      "tinycast"
      "nolight132/tap/sonora"
      "zed"
    ];

    masApps = {
      Bitwarden = 1352778147;
      "Home Assistant" = 1099568401;
    };
  };
}
