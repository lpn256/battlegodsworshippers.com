nix
# /etc/nixos/modules/secrets.nix
let
  # Your personal SSH public key (~/.ssh/id_ed25519.pub)
  myUserKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIK...";

  # The NixOS machine's host SSH public key (/etc/ssh/ssh_host_ed25519_key.pub)
  myHostKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJ...";

  allKeys = [ myUserKey myHostKey ];
in
{
  "copyparty-config.age".publicKeys = allKeys;
}
