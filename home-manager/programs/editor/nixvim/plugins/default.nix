{
  plugins = {
    indent-blankline = {
      enable = true;
      settings = {
        indent.char = "▏";
      };
    };

    lazygit = {
      enable = true;
      settings = {
        floating_window_winblend = 10;
      };
    };

    markview = {
      enable = true;
    };

    quicker = {
      enable = true;
      settings = {
        edit.enabled = true;
      };
    };

    treesitter = {
      enable = true;
      highlight.enable = true;
      indent.enable = true;
    };
    treesitter-context = {
      enable = true;
      luaConfig.content = ''
        vim.api.nvim_set_hl(0, "TreesitterContextBottom", { underline = true })
      '';
    };
  };

  keymaps = [
    {
      mode = [ "n" ];
      key = "<leader>gg";
      action = ":LazyGit<CR>";
      options.desc = "Open LazyGit with floating window";
    }
    {
      mode = [ "n" ];
      key = "<leader>mv";
      action = ":Markview splitToggle<CR>";
      options.desc = "Toggles `splitview` for current buffer.";
    }

  ];

  imports = [
    ./mini
  ];
}
