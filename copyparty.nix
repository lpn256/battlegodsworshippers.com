# /etc/nixos/modules/copyparty.nix
{ pkgs, ... }: {
  services.copyparty = {
    enable = true;
    user = "copyparty";
    group = "copyparty";
    openFilesLimit = 8192;

    settings = {
      i = "127.0.0.1";
      p = [ 3210 3211 ];

      ah-alg = "argon2";
      ah-salt = "testsalt";

      e2dsa = true;
      e2ts = true;

      ui-filesz = 4;

      readmes = [
        "readme.md" "README.md" "readme.txt" "README.txt"
        "info.txt" "plaintext.md" "transcript.en.txt"
        "transcript.txt" "transcript.md" "plaintext.en.md"
      ];

      no-reload = true;
      no-bauth = true;
      rproxy = 1;
      xff-src = "lan";
      xff-hdr = "x-forwarded-for";

    };

    accounts = {
      autumni.passwordFile = "/etc/nixos/secrets/autumnspass";
      sams.passwordFile = "/etc/nixos/secrets/samspass";
    };

    volumes = {
      "/" = {
        path = "/home/mothmachine/server/copyparty";

        access = {
          r = "*";
          rwdma = [ "autumni" "sams" ];
        };

        flags = {
          fk = 4;
          scan = 60;
          e2d = true;
        };
      };
    };
  };
}
