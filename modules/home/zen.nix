# Zen browser (Firefox-based), via github:0xc000022070/zen-browser-flake
{ inputs, ... }:
let
  # Force-install extensions from addons.mozilla.org, keyed by extension ID
  fromAMO = slug: {
    install_url = "https://addons.mozilla.org/firefox/downloads/latest/${slug}/latest.xpi";
    installation_mode = "force_installed";
  };
in
{
  imports = [ inputs.zen-browser.homeModules.beta ];

  programs.zen-browser = {
    enable = true;
    setAsDefaultBrowser = true;

    policies.ExtensionSettings = {
      "uBlock0@raymondhill.net" = fromAMO "ublock-origin";
      "{d634138d-c276-4fc8-924b-40a0ea21d284}" = fromAMO "1password-x-password-manager";
    };
  };
}
