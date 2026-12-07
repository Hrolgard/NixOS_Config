{ pkgs, ... }:
{
  #packages
  home.packages = with pkgs; [
    discord
    nextcloud-client
    htop
    lazygit
  ];

  #shell aliases
  home.shellAliases = {
    # Behält die aktuelle + 2 ältere Systemgenerationen, räumt dann den Store auf
    nix-clean = "sudo nix-env --profile /nix/var/nix/profiles/system --delete-generations +3 && sudo nix-collect-garbage";
  };
}
