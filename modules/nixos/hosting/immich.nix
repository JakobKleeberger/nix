{ pkgs, ... }: {
  services.immich = {
    enable = true;
    port = 2283;
    host = "0.0.0.0";
    openFirewall = true;
    environment.IMMICH_LOG_LEVEL = "warn";
    mediaLocation = "/var/lib/immich";
    accerlationDevices = null;
  };

  users.users.immich.extraGroups = [ "video" "render" ];
  
}
