{lib, ...}: {
  imports = lib.imports ["darwin/base" "darwin/ruby"];

  # home-manager on darwin doesn't support gpg-agent service, so it needs to be enabled here
  programs.gnupg.agent.enable = true;

  homebrew = {
    brews = [
      "pinentry-mac"

      {
        name = "postgresql@18";
        restart_service = "changed";
      }
      {
        name = "mariadb";
        restart_service = "changed";
      }
      {
        name = "valkey";
        restart_service = "changed";
      }
    ];

    casks = [
      "imaging-edge-webcam"
      "keyboardcleantool"
      "private-internet-access"
    ];
  };
}
