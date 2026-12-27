{config, ...}: {
  imports = [./mise.nix];

  home.sessionVariables = {
    PYTHON_HISTORY = "${config.xdg.dataHome}/python_history";
  };

  # pin versions for better reproducibility
  programs.mise.globalConfig.tools = {
    python = {
      version = "3.13";
      # replaces the deprecated default_packages_file
      postinstall = "python -m pip install --upgrade setuptools";
    };
    "pypi:ruff" = "latest";
  };
}
