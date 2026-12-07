{ config, ... }:
{
  services.sunshine = {
    enable = true;
    autoStart = config.machine_config.instance == "desktop";
    capSysAdmin = true;
    openFirewall = true;
    # Use kernel capture rather than wlgrab to avoid prompting for a screen selection on startup.
    settings.capture = "kms";
  };
}
