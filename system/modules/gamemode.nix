{ ... }:
{
  powerManagement.cpuFreqGovernor = "performance";

  programs.gamemode = {
    enable = true;
    settings.general.desiredgov = "performance";
  };
}
