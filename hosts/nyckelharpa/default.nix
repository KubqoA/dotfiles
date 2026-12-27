{lib, ...}: {
  imports = lib.imports ["darwin/base" "darwin/ruby"];

  # home-manager on darwin doesn't support gpg-agent service, so it needs to be enabled here
  programs.gnupg.agent.enable = true;

  # libpq is keg-only, expose psql and pg_config (needed to build the pg gem)
  environment.systemPath = ["/opt/homebrew/opt/libpq/bin"];

  homebrew = {
    # Databases run in per-project containers (OrbStack), only client libraries are installed natively
    brews = [
      "pinentry-mac"
      "libpq" # pg gem and psql
    ];

    casks = [
      "imaging-edge-webcam"
      "keyboardcleantool"
      "private-internet-access"
    ];
  };
}
