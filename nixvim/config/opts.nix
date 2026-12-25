{
  clipboard = {
    register = "unnamedplus";
    providers.wl-copy.enable = true;
  };

  opts = {
    updatetime = 50;
    undofile = true;

    # line numbers
    number = true;
    relativenumber = true;

    # indentation
    expandtab = true;
    shiftwidth = 4;
    smartindent = true;
    softtabstop = 4;
    tabstop = 4;

    # line visibility
    scrolloff = 8;
    wrap = false;

    # search
    ignorecase = true;
    smartcase = true;
    wildmode = "list:longest";

    # appearance
    colorcolumn = "80,120";
    signcolumn = "yes";
    winborder = "rounded";

    # folding
    foldexpr = "v:lua.vim.treesitter.foldexpr()";
    foldlevel = 99;
    foldmethod = "expr";

    # allow project configs
    ex = true;
  };
}
