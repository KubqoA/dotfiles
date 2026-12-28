{
  config,
  lib,
  pkgs,
  ...
}: {
  options = with lib; {
    programs.fish.art = mkOption {
      type = types.nullOr types.str;
      default = builtins.replaceStrings ["\\"] ["\\\\"] ''
                _    .  ,   .           .
            *  / \_ *  / \_      _  *        *   /\'__        *
              /    \  /    \,   ((        .    _/  /  \  *'.
         .   /\/\  /\/ :' __ \_  `          _^/  ^/    `--.
            /    \/  \  _/  \-'\      *    /.' ^_   \_   .'\  *
          /\  .-   `. \/     \ /==~=-=~=-=-;.  _/ \ -. `_/   \
         /  `-.__ ^   / .-'.--\ =-=~_=-=~=^/  _ `--./ .-'  `-
        /        `.  / /       `.~-^=-=~=^=.-'      '-._ `._
      '';
    };
  };

  config.programs.fish = {
    enable = true;
    plugins = [
      {
        name = "fish-async-prompt";
        src = pkgs.fishPlugins.async-prompt;
      }
      {
        # Patch from https://github.com/thenktor/hydro to show username@hostname on SSH connections
        name = "hydro";
        src = pkgs.applyPatches {
          name = "hydro-user-host";
          src = pkgs.fishPlugins.hydro.src;
          patches = [./hydro-user-host.patch];
        };
      }
      {
        name = "sponge";
        src = pkgs.fishPlugins.sponge;
      }
    ];
    functions = {
      fish_greeting =
        if builtins.isString config.programs.fish.art
        then ''echo -n "${config.programs.fish.art}"''
        else "";
    };
  };

  # Sourced before conf.d/plugin-hydro.fish, so hydro's variable handlers don't run on startup
  config.xdg.configFile."fish/conf.d/hydro-settings.fish".text = ''
    status is-interactive || exit
    set -g fish_prompt_pwd_dir_length 10
    set -g hydro_symbol_start "\n"
    set -g hydro_symbol_prompt "❯"
    set -g hydro_symbol_git_dirty "*"
    set -g hydro_symbol_git_ahead "⇡"
    set -g hydro_symbol_git_behind "⇣"
    set -g hydro_color_pwd blue
    set -g hydro_color_git brblack
    set -g hydro_color_prompt magenta
    set -g hydro_color_duration yellow
    set -g hydro_multiline true
    set -g hydro_cmd_duration_threshold 10000
  '';
}
