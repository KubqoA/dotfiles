{
  config,
  lib,
  pkgs,
  ...
}: {
  programs.git.ignores = ["mise.local.toml"];

  homebrew.brews = ["mise"];

  programs.mise = {
    enable = true;
    # On macOS manage mise by homebrew - more frequent updates
    package = lib.brew-alias pkgs "mise";
    # Activated with shims below, the full activation runs `mise hook-env` before every prompt
    enableFishIntegration = false;
    # globalConfig goes to conf.d/50-home-manager.toml, config.toml stays writable for `mise use -g`
    mutableSettings = true;
    # We have programs.nix-ld.enable = true; so we don't need to compile everything
    globalConfig.settings.all_compile = false;
  };

  # Same as `mise activate fish --shims`, without starting mise
  programs.fish.interactiveShellInit = ''
    fish_add_path --global --move --path "${config.xdg.dataHome}/mise/shims"
  '';
}
