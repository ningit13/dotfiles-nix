{
  programs.nixvim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    globals = {
      mapleader = " ";
    };

    colorschemes.tokyonight = {
      enable = true;
      settings = {
        style = "night";
        transparent = true;
      };
    };

    opts = {
      number = true;
      cursorline = true;
      # Enable global status line.
      laststatus = 3;
      signcolumn = "yes:2";

      # Use system clipboard for all yank/paste operations
      clipboard = "unnamedplus";

      # Allow l to move to the next line at end of line
      whichwrap = "b,s,l,h,<,>,[,]";

      expandtab = true;
      tabstop = 4;
      shiftwidth = 4;

      cindent = true;
      ignorecase = true;
      completeopt = "menuone,noselect,fuzzy";

      winborder = "single";
      pumborder = "single";

      # Disable swap files and enable undo files for persistent undo history
      swapfile = false;
      undofile = true;
      undolevels = 10000;
    };

    extraConfigLua = ''
      vim.api.nvim_set_hl(0, "WinSeparator", { fg = "#613d3d" })

      local pmenu = vim.api.nvim_get_hl(0, { name = "Pmenu", link = false })
      vim.api.nvim_set_hl(0, "PmenuBorder", { fg = "#18606e", bg = pmenu.bg })

      vim.diagnostic.config({
        jump = {
          on_jump = function(diagnostic, bufnr)
            if diagnostic then
              vim.diagnostic.open_float({ bufnr = bufnr, scope = 'cursor', focus = false })
            end
          end,
        },
      })
    '';

    highlight = {
      YankPut = {
        bg = "#194d33";
      };
    };

    autoCmd = [
      # Highlight the yanked text
      {
        event = [
          "TextYankPost"
        ];
        callback.__raw = ''
          function()
            vim.hl.on_yank({ higroup = 'YankPut', timeout = 500 })
          end
        '';
      }
    ];

    imports = [
      ./plugins
      ./keymaps.nix
      ./lsp.nix
    ];
  };
}
