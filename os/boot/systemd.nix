{ config, lib, ... }:
{
  imports = [ ./common.nix ];

  boot = {
    loader.systemd-boot = {
      enable = true;
      netbootxyz.enable = true;
      memtest86.enable = true;
    };
  };
}
