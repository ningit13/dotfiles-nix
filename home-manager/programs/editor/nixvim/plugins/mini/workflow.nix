{
  plugins.mini = {
    modules = {
      clue = {
        triggers.__raw = ''
          {
            { mode = 'n', keys = '<Leader>' },
            { mode = 'x', keys = '<Leader>' },
            { mode = 'n', keys = '[' },
            { mode = 'x', keys = ']' },
            { mode = 'i', keys = '<C-x>' },
            { mode = 'n', keys = 'g' },
            { mode = 'x', keys = 'g' },
            { mode = 'n', keys = "'" },
            { mode = 'x', keys = "'" },
            { mode = 'n', keys = '`' },
            { mode = 'x', keys = '`' },
            { mode = 'n', keys = '"' },
            { mode = 'x', keys = '"' },
            { mode = 'i', keys = '<C-r>' },
            { mode = 'c', keys = '<C-r>' },
            { mode = 'n', keys = '<C-w>' },
            { mode = 'n', keys = 'z' },
            { mode = 'x', keys = 'z' },
            { mode = 'n', keys = '<C-u>' },
          }
        '';
        clues.__raw = ''
          {
            require('mini.clue').gen_clues.square_brackets(),
            require('mini.clue').gen_clues.builtin_completion(),
            require('mini.clue').gen_clues.g(),
            require('mini.clue').gen_clues.marks(),
            require('mini.clue').gen_clues.registers(),
            require('mini.clue').gen_clues.windows({ submode_move = true, submode_resize = true }),
            require('mini.clue').gen_clues.z(),
          }
        '';
        window.delay = 500;
      };

      diff = {
        view = {
          style = "sign";
        };
      };

      files = {
        windows.preview = true;
      };

      git = { };

      pick = { };

      sessions = {
        directory.__raw = "vim.fn.stdpath('data') .. '/session'";
        file = "";
      };
    };
  };

  keymaps = [
    {
      mode = [ "n" ];
      key = "<C-u>e";
      action = ":lua MiniFiles.open()<CR>";
      options.desc = "Open current working directory in a last used state.";
    }
    {
      mode = [ "n" ];
      key = "<C-u>E";
      action = ":lua MiniFiles.open(vim.api.nvim_buf_get_name(0))<CR>";
      options.desc = "Open directory of current file (in last used state) focused on the file.";
    }
    {
      mode = [ "n" ];
      key = "<C-u><C-u>";
      action = ":lua MiniPick.builtin.files({ tool = 'git' })<CR>";
      options.desc = "List all files recursively. { tool = 'git' }";
    }
    {
      mode = [ "n" ];
      key = "<C-u><C-b>";
      action = ":lua MiniPick.builtin.buffers()<CR>";
      options.desc = "Pick from buffers.";
    }
    {
      mode = [ "n" ];
      key = "<C-u><C-g>";
      action = ":lua MiniPick.builtin.grep_live()<CR>";
      options.desc = "Pick from pattern matches with live feedback.";
    }
  ];
}
