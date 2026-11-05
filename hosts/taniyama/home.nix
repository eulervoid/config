{ lib, options, ... }:
{
  imports = [ ../../home ];
  home.stateVersion = "26.11";

  # Intel Mac on nixpkgs 26.05: skip the language toolchains (Node.js would build from source)
  dev.packageGroups = lib.remove "languages" options.dev.packageGroups.default;
}
