{
  lib,
  ...
}:
let
  inherit (lib.generators) mkLuaInline;
  inherit (lib.nvim.dag) entryAfter;

  lspCommands = {
    clangd = [ "clangd" ];
    csharp_ls = mkLuaInline ''
      function(dispatchers, config)
         return vim.lsp.rpc.start({ 'csharp-ls', '--features', 'razor-support' , '--features', 'metadata-uris'}, dispatchers, {
          cwd = config.cmd_cwd or config.root_dir,
          env = config.cmd_env,
          detached = config.detached,
        })
      end
    '';
    gopls = [ "gopls" ];
    jdt-language-server = mkLuaInline ''
      {
        'jdtls',
        '-configuration',
        get_jdtls_config_dir(),
        '-data',
        get_jdtls_workspace_dir(),
        get_jdtls_jvm_args(),
      }
    '';
    lua-language-server = [ "lua-language-server" ];
    rust-analyzer = [ "rust-analyzer" ];
  };

  formatterCommands = {
    astyle = "astyle";
    clang-format = "clang-format";
    csharpier = "csharpier";
    gofmt = "gofmt";
    gofumpt = "gofumpt";
    goimports = "goimports";
    golines = "golines";
    indent = "indent";
    rustfmt = "rustfmt";
    stylua = "stylua";
  };
in {
  vim.lsp.servers = lib.mapAttrs (_: cmd: { cmd = lib.mkForce cmd; }) lspCommands;

  vim.formatter.conform-nvim.setupOpts.formatters = lib.mapAttrs (_: command: {
    command = lib.mkForce command;
  }) formatterCommands;

  vim.debugger.nvim-dap.adapters = {
    lldb.command = lib.mkForce "lldb-dap";
    codelldb.executable.command = lib.mkForce "codelldb";
    codelldb.executable.args = lib.mkForce [ "--port" "\${port}" ];
    jls.command = lib.mkForce "jls-dap";
  };

  vim.pluginRC.nvim-dap-go = entryAfter ["nvim-dap"] ''
    require('dap-go').setup {
      delve = {
        path = 'delve',
      }
    }
  '';
}
