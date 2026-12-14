{
  den.aspects.programs.umbriel.keys.window.homeManager.programs.umbriel.settings.keybinds = {
    "Mod+Q" = {
      action = "window-close";
      repeat = false;
    };
    "Mod+Shift+Q" = {
      action = "window-kill";
      repeat = false;
    };
    "Mod+O" = {
      action = "overview-toggle";
      repeat = false;
    };
    "Mod+Shift+Escape" = {
      action = "shortcuts-inhibit-toggle";
      allow_when_inhibited = true;
      repeat = false;
    };
    "Mod+T" = {
      action = "window-toggle-floating";
      repeat = false;
    };
    "Mod+Shift+T" = {
      action = "window-focus-switch-floating";
      repeat = false;
    };
    "Mod+F" = {
      action = "window-toggle-maximize-to-edges";
      repeat = false;
    };
    "Mod+Shift+F" = {
      action = "window-toggle-fullscreen";
      repeat = false;
    };
    "Mod+Ctrl+Shift+F" = {
      action = "window-toggle-windowed-fullscreen";
      repeat = false;
    };
    "Mod+Alt+F" = {
      action = "window-toggle-maximize";
      repeat = false;
    };
    "Mod+R" = "window-cycle-primary-extent";
    "Mod+Shift+R" = "window-cycle-primary-extent-back";
    "Mod+Minus" = "window-modify-primary-extent -0.02";
    "Mod+Equal" = "window-modify-primary-extent +0.02";
    "Mod+Ctrl+Minus" = "window-modify-secondary-extent -0.02";
    "Mod+Ctrl+Equal" = "window-modify-secondary-extent +0.02";
    "Mod+Comma" = "window-consume-left";
    "Mod+Period" = "window-consume-right";
    "Mod+Ctrl+Comma" = "window-consume-from-left";
    "Mod+Ctrl+Period" = "window-consume-from-right";
    "Mod+Shift+Space" = {
      action = "window-move-to-scratchpad";
      repeat = false;
    };
    "Mod+Alt+Space" = "scratchpad-toggle";
    "Mod+Tab" = "scratchpad-focus-next";
    # TODO: Implement resizing with mouse
    # # Move/resize windows with mod + LMB/RMB and dragging
    # "Mod+MouseLeft" = {
    #   action.dispatch.window.drag = [ ];
    #   opts.mouse = true;
    # };
    # "Mod+MouseRight" = {
    #   action.dispatch.window.resize = [ ];
    #   opts.mouse = true;
    # };
  };
}
