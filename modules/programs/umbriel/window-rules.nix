{
  den.aspects.programs.umbriel.homeManager.programs.umbriel.settings.window_rule = [
    { blur = true; }
    {
      match.app_id = "^dev.noctalia.Noctalia$";
      default_floating = true;
      default_floating_size_px = {
        width = 1020;
        height = 900;
      };
    }
    {
      match.app_id = "^dev.noctalia.UmbrielSharePicker$";
      default_floating = true;
      default_floating_size_px = {
        width = 800;
        height = 600;
      };
    }
    {
      match.app_id = "^dev.noctalia.UmbrielShortcuts$";
      default_floating = true;
      default_floating_size_px = {
        width = 940;
        height = 640;
      };
    }
    {
      match.title = "^(Picture-in-Picture|Picture in picture)$";
      default_floating = true;
      default_maximize = false;
      default_position = {
        x = 20;
        y = 20;
        anchor = "bottom_right";
      };
      default_focused = false;
      focus_on_activate = false;
    }
    {
      match.title = "^notificationtoasts_.+_desktop";
      default_position = {
        x = 0;
        y = 0;
        anchor = "bottom_right";
      };
      default_focused = false;
      default_pinned = true;
    }
    # Keep pointer inside game menus. A focus or workspace switch
    # releases the pointer.
    # {
    #   match.app_id = "^steam_app_.*$";
    #   confine_pointer = true;
    # }

    # Scroll slower in specific applications.
    # {
    #   match.app_id = "^chromium$";
    #   touchpad_scroll_factor = 0.5;
    # }

    # Show title bars only on stacking layout.
    {
      match.layout = "stacking";
      title_bar = "on";
    }

    # Keep application rendered in the background for applications that
    # do not work without being rendered (many games work like this).
    # {
    #   match.app_id = "^obs$";
    #   background_render = true;
    # }

    # Automatically maximize windows that are alone in their
    # workspaces.
    {
      match.is_alone = true;
      default_maximize_to_edges = true;
    }
  ];
}
