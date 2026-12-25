{ config, ... }: {
  plugins.treesitter = {
    enable = true;
    folding.enable = true;
    indent.enable = true;
    settings.highlight = {
      enable = true;
      additional_vim_regex_highlighting = false;
    };
    grammarPackages = builtins.attrValues config.plugins.treesitter.package.builtGrammars;
  };
}
