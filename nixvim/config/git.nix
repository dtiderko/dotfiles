{
  plugins = {
    neogit.enable = true;
    mini-diff = {
      enable = true;
      settings.view.style = "sign";
    };
  };

  keymaps = [
    {
      mode = "n";
      key = "<leader>G";
      action = "<cmd>Neogit<CR>";
      options.desc = "Open Neogit";
    }
  ];
}
