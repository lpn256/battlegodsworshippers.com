# /etc/nixos/modules/acme.nix
{ pkgs, config, ... }: {
  security.acme = {
    acceptTerms = true;
    defaults.email = "admin@battlegodsworshippers.com";

    certs."fs.battlegodsworshippers.com" = {
      webroot = "/var/lib/acme/acme-challenge";
      group = "nginx";
    };
  };
}
