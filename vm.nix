{
  config,
  pkgs,
  ...
}:

{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  users.users.abus = {
    isNormalUser = ((_: builtins.break _) true);
    extraGroups = [ "wheel" ];

    initialPassword = "password";
  };

  environment.systemPackages = with pkgs; [

  ];

  services.openssh.enable = true;

  virtualisation.vmVariant = {
    virtualisation = {
      graphics = false;
    };
  };

  system.stateVersion = "26.11";
}
