{
  den.aspects.programs.noctalia-greeter.nixos = {
    services.displayManager.noctalia-greeter = {
      enable = true;
      settings = {
        appearance = {
          scheme = "Catppuccin";
          password_style = "random";
        };
      };
    };
  };
}
