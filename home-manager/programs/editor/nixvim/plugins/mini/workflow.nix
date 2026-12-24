{
  plugins.mini = {
    modules = {
      clue = {
        triggers.__raw = ''
          {
            { mode = 'n', keys = '<Leader>' },
            { mode = 'x', keys = '<Leader>' },
            { mode = 'n', keys = '[' },
            { mode = 'x', keys = '[' },
            { mode = 'n', keys = ']' },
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
            -- surround
            { mode = 'n', keys = 's' },
            -- navigation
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

      extra = { };

      files = {
        windows.preview = true;
      };

      git = { };

      jump = { };
      jump2d = {
        spotter.__raw = "require('mini.jump2d').builtin_opts.word_start.spotter";
        view = {
          dim = true;
        };
        allowed_windows = {
          not_current = false;
        };
      };

      pick = { };

      sessions = {
        directory.__raw = "vim.fn.stdpath('data') .. '/session'";
        file = "";
      };
    };

    luaConfig.post = ''
      MiniPick.registry.buffers = function(local_opts)
        local wipeout_cur = function()
          vim.api.nvim_buf_delete(MiniPick.get_picker_matches().current.bufnr, {})
        end

        local buffer_mappings = {
          wipeout = {
            char = '<C-d>',
            func = wipeout_cur
          },
        }
        return MiniPick.builtin.buffers(local_opts, { mappings = buffer_mappings })
      end

      MiniPick.registry.grep_live = function(local_opts)
        local open_qf = function()
          local list = MiniPick.get_picker_items()
          MiniPick.stop()
          MiniPick.default_choose_marked(list)
        end

        local grep_live_mappings = {
          open_quickfix = {
            char = '<C-q>',
            func = open_qf
          },
        }
        return MiniPick.builtin.grep_live(local_opts, { mappings = grep_live_mappings })
      end
    '';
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
      key = "<C-u><C-e>";
      action = ":lua MiniFiles.open(vim.api.nvim_buf_get_name(0))<CR>";
      options.desc = "Open directory of current file (in last used state) focused on the file.";
    }
    {
      mode = [ "n" ];
      key = "<Leader>f";
      action = ":lua MiniJump2d.start(MiniJump2d.builtin_opts.single_character)<CR>";
      options.desc = "Jump to single character taken from user input.";
    }
    {
      mode = [ "n" ];
      key = "<Leader>j";
      action = ":lua MiniJump2d.start(MiniJump2d.builtin_opts.query)<CR>";
      options.desc = "Jump to query from user input.";
    }
    {
      mode = [ "n" ];
      key = "<C-u><C-u>";
      action = "<CMD>Pick files tool='git'<CR>";
      options.desc = "List all files recursively. { tool = 'git' }";
    }
    {
      mode = [ "n" ];
      key = "<C-u><C-b>";
      action = "<CMD>Pick buffers<CR>";
      options.desc = "Pick from buffers.";
    }
    {
      mode = [ "n" ];
      key = "<C-u><C-g>";
      action = "<CMD>Pick grep_live<CR>";
      options.desc = "Pick from pattern matches with live feedback.";
    }
    {
      mode = [ "n" ];
      key = "<Leader>sl";
      action = ":lua MiniSessions.select()<CR>";
      options.desc = "Select session interactively and perform action.";
    }
  ];
}
