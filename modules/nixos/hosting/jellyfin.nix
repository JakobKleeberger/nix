{ pkgs, ... }: {
  services.jellyfin = {
    enable = true;
    openFirewall = true;
    group = "users";
    user = "homelab";
  };

  services.radarr = {
    enable = true;
    openFirewall = true;
    group = "users";
    user = "homelab";
    dataDir = "/home/homelab/radarr";
  };

  services.sonarr = {
    enable = true;
    openFirewall = true;
    group = "users";
    user = "homelab";
    dataDir = "/home/homelab/sonarr";
  };

  services.sabnzbd = {
    enable = true;
    openFirewall = true;
    group = "users";
    user = "homelab";
  };

  services.jellyseerr = {
    enable = true;
    openFirewall = true;
  };

  environment.systemPackages = with pkgs; [
    jellyfin
    jellyfin-web
    jellyfin-ffmpeg
    sabnzbd
  ];
}
