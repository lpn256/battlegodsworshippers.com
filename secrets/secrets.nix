# /etc/nixos/secrets/secrets.nix
let
  autumni = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBpzsiv4fiB+lxM0z6MlhJjpcKV4SjdWeEZeHsOZWdOS admin@battlegodsworshippers.com";
  users = [ autumni ];

  battlegodsworshippers = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHelYKeD0Q2DITUZw0NG+395QmVjnq9kMeQKa34C8cXI admin@battlegodsworshippers.com";

  systems = [ battlegodsworshippers ];

in {
  "autumnspass.age".publicKeys = users ++ systems;
}
