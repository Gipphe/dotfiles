{
  den.aspects.system.fprint.nixos = {
    services.fprintd.enable = true;
    security.pam.services = {
      login.fprintAuth = true;
      sddm-autologin.fprintAuth = true;
      sddm-greeter.fprintAuth = true;
      sddm.fprintAuth = true;
      sudo.fprintAuth = true;
    };
  };
}
