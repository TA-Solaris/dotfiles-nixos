{ pkgs, lib, config, ... }: let
  # TODO: Remove this 1.0.168 pin once nixpkgs Discord starts without the discord_desktop_core error.
  nixpkgsDiscord = import (builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/0bb8272318b4ca41bf0edc6224df3e3e3046b70d.tar.gz";
    sha256 = "sha256-S5keGWzaKpuXo9MNoIC2FfTIuTyTnx8P4NhYJMEsTLI=";
  }) {
    system = pkgs.stdenv.hostPlatform.system;
    config.allowUnfree = true;
  };
in {

  options = {
    discord.enable = lib.mkEnableOption "enable discord";
  };

  config = lib.mkIf config.discord.enable {
    environment.systemPackages = [
      nixpkgsDiscord.discord
    ];
  };

}
