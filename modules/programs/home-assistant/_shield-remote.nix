{ entity }:
let
  blank = {
    type = "button";
    hold_action.action = "none";
    show_icon = false;
    tap_action.action = "none";
  };
  direction.up = {
    type = "button";
    hold_action.action = "none";
    icon = "mdi:arrow-up-bold";
    tap_action = {
      action = "perform-action";
      data.command = "DPAD_UP";
      perform_action = "remote.send_command";
      target.entity_id = "remote.${entity}";
    };
  };
  direction.left = {
    type = "button";
    hold_action.action = "none";
    icon = "mdi:arrow-left-bold";
    tap_action = {
      action = "perform-action";
      data.command = "DPAD_LEFT";
      perform_action = "remote.send_command";
      target.entity_id = "remote.${entity}";
    };
  };
  direction.center = {
    type = "button";
    hold_action = {
      action = "perform-action";
      data = {
        command = "DPAD_CENTER";
        hold_secs = 0.5;
      };
      perform_action = "remote.send_command";
      target.entity_id = "remote.${entity}";
    };
    icon = "mdi:circle";
    tap_action = {
      action = "perform-action";
      data.command = "DPAD_CENTER";
      perform_action = "remote.send_command";
      target.entity_id = "remote.${entity}";
    };
  };
  direction.right = {
    type = "button";
    hold_action.action = "none";
    icon = "mdi:arrow-right-bold";
    tap_action = {
      action = "perform-action";
      data.command = "DPAD_RIGHT";
      perform_action = "remote.send_command";
      target.entity_id = "remote.${entity}";
    };
  };
  direction.down = {
    type = "button";
    hold_action.action = "none";
    icon = "mdi:arrow-down-bold";
    tap_action = {
      action = "perform-action";
      data.command = "DPAD_DOWN";
      perform_action = "remote.send_command";
      target.entity_id = "remote.${entity}";
    };
  };
  button.back = {
    type = "button";
    hold_action = {
      action = "perform-action";
      data = {
        command = "BACK";
        hold_secs = 0.5;
      };
      perform_action = "remote.send_command";
      target.entity_id = "remote.${entity}";
    };
    icon = "mdi:arrow-left";
    tap_action = {
      action = "perform-action";
      data.command = "BACK";
      perform_action = "remote.send_command";
      target.entity_id = "remote.${entity}";
    };
  };
  button.home = {
    type = "button";
    hold_action = {
      action = "perform-action";
      data = {
        command = "HOME";
        hold_secs = 0.5;
      };
      perform_action = "remote.send_command";
      target.entity_id = "remote.${entity}";
    };
    icon = "mdi:home-outline";
    tap_action = {
      action = "perform-action";
      data.command = "HOME";
      perform_action = "remote.send_command";
      target.entity_id = "remote.${entity}";
    };
  };
  button.assist = {
    type = "button";
    hold_action = {
      action = "perform-action";
      data = {
        command = "ASSIST";
        hold_secs = 0.5;
      };
      perform_action = "remote.send_command";
      target.entity_id = "remote.${entity}";
    };
    icon = "mdi:microphone";
    tap_action = {
      action = "perform-action";
      data.command = "ASSIST";
      perform_action = "remote.send_command";
      target.entity_id = "remote.${entity}";
    };
  };
  media.rewind = {
    type = "button";
    hold_action = {
      action = "perform-action";
      data.command = "MEDIA_REWIND";
      perform_action = "remote.send_command";
      target.entity_id = "remote.${entity}";
    };
    icon = "mdi:skip-previous";
    tap_action = {
      action = "perform-action";
      data.command = "MEDIA_PREVIOUS";
      perform_action = "remote.send_command";
      target.entity_id = "remote.${entity}";
    };
  };
  media.play-pause = {
    type = "button";
    hold_action = {
      action = "perform-action";
      data.command = "MEDIA_STOP";
      perform_action = "remote.send_command";
      target.entity_id = "remote.${entity}";
    };
    icon = "mdi:play-pause";
    tap_action = {
      action = "perform-action";
      data.command = "MEDIA_PLAY_PAUSE";
      perform_action = "remote.send_command";
      target.entity_id = "remote.${entity}";
    };
  };
  media.fast-forward = {
    type = "button";
    hold_action = {
      action = "perform-action";
      data.command = "MEDIA_FAST_FORWARD";
      perform_action = "remote.send_command";
      target.entity_id = "remote.${entity}";
    };
    icon = "mdi:skip-next";
    tap_action = {
      action = "perform-action";
      data.command = "MEDIA_NEXT";
      perform_action = "remote.send_command";
      target.entity_id = "remote.${entity}";
    };
  };
  volume.mute = {
    type = "button";
    hold_action.action = "none";
    icon = "mdi:volume-off";
    tap_action = {
      action = "perform-action";
      data.command = "MUTE";
      perform_action = "remote.send_command";
      target.entity_id = "remote.${entity}";
    };
  };
  volume.down = {
    type = "button";
    hold_action.action = "none";
    icon = "mdi:volume-medium";
    tap_action = {
      action = "perform-action";
      data.command = "VOLUME_DOWN";
      perform_action = "remote.send_command";
      target.entity_id = "remote.${entity}";
    };
  };
  volume.up = {
    type = "button";
    hold_action.action = "none";
    icon = "mdi:volume-high";
    tap_action = {
      action = "perform-action";
      data.command = "VOLUME_UP";
      perform_action = "remote.send_command";
      target.entity_id = "remote.${entity}";
    };
  };
  app.youtube = {
    type = "button";
    hold_action.action = "none";
    icon = "mdi:youtube";
    tap_action = {
      action = "perform-action";
      data.activity = "https://www.youtube.com";
      perform_action = "remote.turn_on";
      target.entity_id = "remote.${entity}";
    };
  };
  app.netflix = {
    type = "button";
    hold_action.action = "none";
    icon = "mdi:netflix";
    tap_action = {
      action = "perform-action";
      data.activity = "netflix://";
      perform_action = "remote.turn_on";
      target.entity_id = "remote.${entity}";
    };
  };
  app.amazon-prime = {
    type = "picture";
    hold_action.action = "none";
    image = "https://upload.wikimedia.org/wikipedia/commons/thumb/1/11/Amazon_Prime_Video_logo.svg/450px-Amazon_Prime_Video_logo.svg.png";
    tap_action = {
      action = "perform-action";
      data.activity = "https://app.primevideo.com";
      perform_action = "remote.turn_on";
      target.entity_id = "remote.${entity}";
    };
  };
  app.disney-plus = {
    type = "picture";
    hold_action.action = "none";
    image = "https://upload.wikimedia.org/wikipedia/commons/thumb/3/3e/Disney%2B_logo.svg/440px-Disney%2B_logo.svg.png";
    tap_action = {
      action = "perform-action";
      data.activity = "https://www.disneyplus.com";
      perform_action = "remote.turn_on";
      target.entity_id = "remote.${entity}";
    };
  };
in
{
  type = "vertical-stack";
  cards = [
    {
      type = "horizontal-stack";
      grid_options.columns = "full";
      cards = [
        {
          type = "entities";
          entities = [ { entity = "remote.${entity}"; } ];
        }
        {
          type = "button";
          tap_action.action = "none";
          hold_action.action = "none";
          show_icon = false;
        }
        {
          type = "button";
          hold_action.action = "none";
          icon = "mdi:menu";
          tap_action = {
            action = "perform-action";
            data.command = "MENU";
            perform_action = "remote.send_command";
            target.entity_id = "remote.${entity}";
          };
        }
      ];
    }
    {
      type = "grid";
      columns = 3;
      square = true;
      cards = [
        blank
        direction.up
        blank
        direction.left
        direction.center
        direction.right
        blank
        direction.down
        blank
      ];
    }
    {
      type = "grid";
      columns = 2;
      square = false;
      cards = [
        button.back
        button.home
        media.fast-forward
        button.assist
        media.play-pause
        volume.up
        media.rewind
        volume.down
      ];
    }
    app.netflix
    {
      attribute = "current_activity";
      entity = "remote.${entity}";
      type = "entity";
    }
    {
      entity = "media_player.${entity}";
      type = "media-control";
    }
  ];
}
