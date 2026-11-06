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
    dataDir = "/var/lib/radarr";
  };

  services.sonarr = {
    enable = true;
    openFirewall = true;
    group = "users";
    user = "homelab";
    dataDir = "/var/lib/sonarr";
  };

  services.sabnzbd = {
    enable = true;
    openFirewall = true;
    allowConfigWrite = true;
    settings.misc.host = "0.0.0.0";
    settings.misc.inet_exposure = 4;
    settings.misc.port = 8088;
    group = "users";
    user = "homelab";
  };

  services.seerr = {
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
