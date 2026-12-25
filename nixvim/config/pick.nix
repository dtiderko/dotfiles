{
  plugins = {
    mini-icons.enable = true;
    mini-pick.enable = true;
  };

  keymaps = [
    {
      mode = "n";
      key = "<leader><leader>";
      action = "<cmd>Pick files<CR>";
    }
    {
      mode = "n";
      key = "<leader>g";
      action = "<cmd>Pick grep_live<CR>";
    }
  ];
}
