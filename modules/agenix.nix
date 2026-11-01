# /etc/nixos/modules/agenix.nix
{ config, ... }: {
  age = {
    identityPaths = [ "/etc/nixos/secrets/sys_key" ];

    secrets = {
      autumnspass = {
        file = "/etc/nixos/secrets/autumnspass.age";
        owner = "copyparty";
        group = "copyparty";
        mode = "0400";
      };
    };
  };
}
