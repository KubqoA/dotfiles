{
  config,
  inputs,
  lib,
  pkgs,
  ...
}: {
  imports = [
    inputs.sops-nix.homeManagerModules.sops
    ./aliases.nix
    ./fish.nix
    ./git.nix
    ./homebrew.nix
    ./neovim
    ./xdg.nix
  ];

  home = {
    username = config.username;
    homeDirectory = config.homePath;

    packages = with pkgs; [home-manager];

    # Disable the Last login message in the terminal
    file.".hushlogin".text = "";
  };

  programs = {
    bat = {
      enable = true;
      config.theme = "base16";
    };
    fzf.enable = true;
    zoxide = {
      enable = true;
      # Sourced from a file generated at build time instead of running `zoxide init` on every start
      enableFishIntegration = false;
    };
    fish.interactiveShellInit = lib.mkIf config.programs.zoxide.enable ''
      source ${pkgs.runCommand "zoxide-init.fish" {} "${lib.getExe config.programs.zoxide.package} init fish > $out"}
    '';
  };

  home.stateVersion = "25.11";
}
