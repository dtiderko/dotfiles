{
  plugins.blink-cmp = {
    enable = true;
    settings = {
      keymap = {
        preset = "default";
        "<Tab>" = [
          "accept"
          "fallback"
        ];
      };

      completion = {
        list.selection.auto_insert = false;
        documentation = {
          auto_show = true;
          auto_show_delay_ms = 0;
        };
      };
    };
  };

  # transparent backgrounds
  highlight = {
    BlinkCmpMenu.bg = "none";
    BlinkCmpMenuBorder.bg = "none";
  };
}
