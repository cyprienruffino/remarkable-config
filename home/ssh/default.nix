# Who can log in over SSH (Dropbear reads ~/.ssh/authorized_keys)
{ config, lib, ... }:

{
  options.ssh.authorizedKeys = lib.mkOption {
    type = lib.types.listOf lib.types.str;
    default = [ ];
    description = "Public keys allowed to log in as root";
  };

  config = {
    ssh.authorizedKeys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKrfqXtL1R+8sS2HeNiPuKg/uBEzYtCD3rXmXXuYK0/f cyprien@nixos" # this PC
    ];
    home.file.".ssh/authorized_keys".text = lib.concatLines config.ssh.authorizedKeys;
  };
}
