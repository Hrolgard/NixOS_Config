{ ... }:
{
  imports = [ ./gamemode.nix ];

  # Enable Sound
  security.rtkit.enable = true;
  services.pipewire = {
    jack.enable = true;
  };

  # Grant audio & realtime privileges to your user
  users.users."hrolgard".extraGroups = [
    "audio"
    "realtime"
  ];

  # Lock memory & set realtime priority limits for DAWs
  security.pam.loginLimits = [
    {
      domain = "@audio";
      item = "memlock";
      type = "-";
      value = "unlimited";
    }
    {
      domain = "@audio";
      item = "rtprio";
      type = "-";
      value = "99";
    }
  ];
}
