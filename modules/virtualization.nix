{ config, pkgs, ... }:

{
  virtualisation.libvirtd.enable = true;

  programs.virt-manager.enable = true;

  security.polkit.enable = true;

  environment.systemPackages = with pkgs; [
    polkit_gnome
  ];

  users.users.kistkin.extraGroups = [ "libvirtd" ];
}
