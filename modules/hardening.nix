
{ config, pkgs, ... }:

{
  # System logging
  services.journald = {
    settings.Journal = {
      Storage = "volatile";
      RuntimeMaxUse = "64M";
      RuntimeKeepFree = "16M";

      MaxLevelStore = "warning";
      MaxLevelSyslog = "warning";
      MaxLevelKMsg = "none";
      MaxLevelConsole = "none";
      MaxLevelWall = "none";

      Audit = false;

      ForwardToSyslog = false;
      ForwardToKMsg = false;
      ForwardToConsole = false;
      ForwardToWall = false;
    };

    upload.enable = false;
  };

  # Temporary log storage
  fileSystems."/var/log" = {
    device = "none";
    fsType = "tmpfs";
    options = [
      "size=64M"
      "mode=0755"
      "nosuid"
      "nodev"
      "noexec"
    ];
  };

  # Temporary directories
  boot.tmp = {
    useTmpfs = true;
    cleanOnBoot = true;
  };

  fileSystems."/var/tmp" = {
    device = "none";
    fsType = "tmpfs";
    options = [
      "size=512M"
      "mode=1777"
      "nosuid"
      "nodev"
    ];
  };

  # Security hardening
  security = {
    protectKernelImage = true;

    apparmor.enable = true;
    auditd.enable = true;
    audit.enable = true;

    sudo-rs = {
      enable = true;
      execWheelOnly = true;
      wheelNeedsPassword = true;
    };
  };

  # GnuPG agent
  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };

  # Firewall
  networking.firewall = {
    enable = true;
    logRefusedConnections = false;
    allowPing = false;
  };

  # Disable unnecessary services
  services = {
    avahi.enable = false;
    printing.enable = false;
    geoclue2.enable = false;
  };
}

