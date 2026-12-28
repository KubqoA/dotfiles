{lib, ...}: {
  imports = lib.imports ["darwin/base"];

  my.icons = {
    "/Applications/WireGuard.app" = ./icons/wireguard.icns;
  };

  system.keyboard = {
    enableKeyMapping = true;
    nonUS.remapTilde = true;
  };
}
