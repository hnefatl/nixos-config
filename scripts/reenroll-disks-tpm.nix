{ pkgs, lib, ... }:

pkgs.writeShellApplication {
  name = "reenroll-disks-tpm";
  text = lib.readFile ./reenroll-disks-tpm.sh;
}
