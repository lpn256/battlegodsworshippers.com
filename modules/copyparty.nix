# /etc/nixos/modules/copyparty.nix
{ config, pkgs, ... }: {
  services.copyparty = {
    enable = true;
    user = "copyparty";
    group = "copyparty";
    openFilesLimit = 8192;

    settings = {
      i = "127.0.0.1";
      p = [ 3210 3211 ];
      e2dsa = true;
      e2ts = true;
      shr = "/share";
      shr-who = "a";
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
      autumni.passwordFile = config.age.secrets.autumnspass.path;
    };

    volumes = {
      "/burke" = {
        path = "/srv/copyparty/burke";
        access = {
          r = "*";
          rwdma = [ "autumni" ];
        };
        flags = {
          fk = 4;
          scan = 60;
          e2d = true;
        };
      };

      "/nsb" = {
        path = "/srv/copyparty/nsb";
        access = {
          r = "*";
          rwdma = [ "autumni" ];
        };
        flags = {
          fk = 4;
          scan = 60;
          e2d = true;
        };
      };

      "/skaters" = {
        path = "/srv/copyparty/skaters";
        access.rwdma = [ "autumni" ];
        flags = {
          fk = 4;
          scan = 60;
          e2d = true;
        };
      };

      "/upload" = {
        path = "/srv/copyparty/upload";
        access = {
          wG = "*";
          rwdma = [ "autumni" ];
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
