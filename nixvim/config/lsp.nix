{ pkgs, lib, ... }:
let
  servers = [
    "bashls"
    "clangd"
    "cmake"
    "cssls"
    "hls"
    "html"
    "jsonls"
    "lua_ls"
    "nil_ls"
    "ruff"
    "rust_analyzer"
    "ts_ls"
    "ty"
    "zls"
  ];
in
{
  # folding
  autoCmd = [
    {
      event = "LspAttach";
      callback = {
        __raw = ''
          function(args)
            local client = vim.lsp.get_client_by_id(args.data.client_id)

            if client and client:supports_method("textDocument/foldingRange") then
              vim.wo.foldexpr = "v:lua.vim.lsp.foldexpr()"
            end
          end
        '';
      };
    }
  ];

  # formmatting
  plugins.conform-nvim = {
    enable = true;
    settings = {
      formatters_by_ft = {
        lua = [ "stylua" ];
        python = [
          "ruff_fix"
          "ruff_organize_imports"
          "ruff_format"
        ];
      };

      format_on_save = {
        timeout_ms = 500;
        lsp_format = "fallback";
      };
    };
  };
  extraPackages = with pkgs; [
    ruff
    stylua
  ];

  # lsp
  plugins.lspconfig.enable = true;
  lsp = {
    servers = lib.genAttrs servers (_: {
      enable = true;
      packageFallback = true;
    });
    keymaps = [
      # help
      {
        key = "K";
        lspBufAction = "hover";
      }
      {
        key = "gd";
        lspBufAction = "definition";
      }
      {
        key = "gD";
        lspBufAction = "declaration";
      }
      {
        key = "gi";
        lspBufAction = "implementation";
      }
      {
        key = "go";
        lspBufAction = "type_definition";
      }
      {
        key = "gr";
        lspBufAction = "references";
      }
      {
        key = "gs";
        lspBufAction = "signature_help";
      }

      # actions
      {
        key = "<leader>rn";
        lspBufAction = "rename";
      }
      {
        key = "<leader>a";
        lspBufAction = "code_action";
      }

      # diagnostics
      {
        key = "gl";
        action = lib.nixvim.mkRaw "vim.diagnostic.open_float";
      }
    ];
  };
}
