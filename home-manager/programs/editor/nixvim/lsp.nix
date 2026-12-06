{
  plugins.lspconfig.enable = true;

  lsp = {
    inlayHints.enable = true;

    servers = {
      # nix
      nil_ls = {
        enable = true;
      };

      # yaml
      yamlls = {
        enable = true;

        config = {
          schemas = {
            "https://www.schemastore.org/github-workflow.json" = ".github/workflows/*";
            "https://www.schemastore.org/github-action.json" = ".github/actions/*";
          };
        };
      };

      # python
      pyright = {
        enable = true;
      };

      # rust
      rust_analyzer = {
        enable = true;
        package = null;
        cargo.enable = false;
        rustc.enable = false;
        rustfmt.enable = false;
      };
    };
  };
}
