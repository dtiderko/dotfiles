{
  imports = [
    ./cmp.nix
    ./git.nix
    ./keymaps.nix
    ./lsp.nix
    ./oil.nix
    ./opts.nix
    ./pick.nix
    ./treesitter.nix
  ];

  colorschemes.gruvbox = {
    enable = true;
    settings.transparent_mode = true;
  };

  # style

  plugins = {
    blink-indent.enable = true;
    mini-cursorword.enable = true;
    mini-pairs.enable = true;
    mini-hipatterns = {
      enable = true;
      settings.highlighters = {
        fixme = {
          pattern = "%f[%w]()FIXME()%f[%W]";
          group = "MiniHipatternsFixme";
        };
        hack = {
          pattern = "%f[%w]()HACK()%f[%W]";
          group = "MiniHipatternsHack";
        };
        todo = {
          pattern = "%f[%w]()TODO()%f[%W]";
          group = "MiniHipatternsTodo";
        };
        note = {
          pattern = "%f[%w]()NOTE()%f[%W]";
          group = "MiniHipatternsNote";
        };
        hex_color = {
          __raw = "require('mini.hipatterns').gen_highlighter.hex_color()";
        };
      };
    };
  };
}
