{
  plugins.mini = {
    modules = {
      cursorword = { };
      icons = { };
      statusline = { };
      starter = { };

      tabline = {
        format.__raw = ''
          function(buf_id, label)
            local suffix = vim.bo[buf_id].modified and "*" or ""
            return MiniTabline.default_format(buf_id, label) .. suffix
          end
        '';
      };
    };

    # Show only the filename in the statusline, not the full path
    luaConfig.content = ''
      require("mini.statusline").section_filename = function()
        if vim.bo.buftype == "terminal" then
          return "%t"
        end
        return "%f"
      end
    '';
  };
}
