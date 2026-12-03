{
  plugins.lspconfig.enable = true;

  lsp = {
    inlayHints.enable = true;

    servers = {
      nil_ls = {
        enable = true;
      };

      yamlls = {
        enable = true;

        config = {
          "https://www.schemastore.org/github-workflow.json" = ".github/workflows/*";
          "https://www.schemastore.org/github-action.json" = ".github/actions/*";
        };
      };

      pyright = {
        enable = true;
      };
    };
  };
}
