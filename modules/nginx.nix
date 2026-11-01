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
      # sams.passwordFile = config.age.secrets.samspass.path;
    };

    volumes = {
      "/" = {
        path = "/home/mothmachine/server/copyparty";

        access = {
          r = "*";
          rwdma = [ "autumni" /* "sams" */ ];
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

[mothmachine@battlegodsworshippers:/etc/nixos/modules]$ ls
acme.nix  agenix.nix  copyparty.nix  nginx.nix

[mothmachine@battlegodsworshippers:/etc/nixos/modules]$ cat nginx.nix
{ pkgs, lib, ... }: {
  services.nginx = {
    enable = true;
    recommendedGzipSettings = true;
    recommendedOptimisation = true;
    recommendedProxySettings = true;
    recommendedTlsSettings = true;

    appendHttpConfig = ''
      # Cloudflare Real IP
      set_real_ip_from 173.245.48.0/20;
      set_real_ip_from 103.21.244.0/22;
      set_real_ip_from 103.22.200.0/22;
      set_real_ip_from 103.31.4.0/22;
      set_real_ip_from 141.101.64.0/18;
      set_real_ip_from 108.162.192.0/18;
      set_real_ip_from 190.93.240.0/20;
      set_real_ip_from 188.114.96.0/20;
      set_real_ip_from 197.234.240.0/22;
      set_real_ip_from 198.41.128.0/17;
      set_real_ip_from 162.158.0.0/15;
      set_real_ip_from 104.16.0.0/13;
      set_real_ip_from 104.24.0.0/14;
      set_real_ip_from 172.64.0.0/13;
      set_real_ip_from 131.0.72.0/22;
      set_real_ip_from 2400:cb00::/32;
      set_real_ip_from 2606:4700::/32;
      set_real_ip_from 2803:f800::/32;
      set_real_ip_from 2405:b500::/32;
      set_real_ip_from 2405:8100::/32;
      set_real_ip_from 2a06:98c0::/29;
      set_real_ip_from 2c0f:f248::/32;

      real_ip_header CF-Connecting-IP;

      proxy_headers_hash_max_size 1024;
      proxy_headers_hash_bucket_size 128;

      upstream cpp_tcp {
        server 127.0.0.1:3210 fail_timeout=1s;
        keepalive 1;
      }
    '';

    virtualHosts = {
      "fs.battlegodsworshippers.com" = {
        forceSSL = true;

        sslCertificate = "/var/lib/acme/fs.battlegodsworshippers.com/fullchain.pem";
        sslCertificateKey = "/var/lib/acme/fs.battlegodsworshippers.com/key.pem";

        locations = {
          "/.well-known/acme-challenge/" = {
            root = "/var/lib/acme/acme-challenge/";
          };

          "/" = {
            proxyPass = "http://cpp_tcp";
            proxyWebsockets = true;

            extraConfig = ''
              client_max_body_size 0;

              proxy_redirect off;
              proxy_buffer_size 16k;
              proxy_buffering off;
              proxy_buffers 32 8k;
              proxy_busy_buffers_size 24k;
              proxy_request_buffering off;

              proxy_set_header Authorization "";
              proxy_set_header Host $host;
              proxy_set_header X-Forwarded-For $http_cf_connecting_ip;
              proxy_set_header X-Forwarded-Proto $scheme;
              proxy_set_header X-Real-IP $remote_addr;
            '';
          };
        };
      };
    };
  };
}
