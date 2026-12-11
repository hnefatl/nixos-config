{ config, lib, ... }:
{
  services.sunshine = {
    enable = true;
    autoStart = config.machine_config.instance == "desktop";
    openFirewall = true;
    settings = {
      capture = "wlr";
      output_name = lib.mkIf (config.machine_config.instance == "desktop") "DP-1";
    };
  };
}
