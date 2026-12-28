{lib, ...}: {
  imports = lib.imports ["darwin/base"];

  # home-manager on darwin doesn't support gpg-agent service, so it needs to be enabled here
  programs.gnupg.agent.enable = true;

  # Hardware and system-level apps, user apps are declared in the home configs
  homebrew = {
    casks = [
      "imaging-edge-webcam"
      "private-internet-access"
    ];
  };
}
