{ lib, pkgs, ... }:
{
  imports = [ ./language-binaries.nix ];
  vim = {
    keymaps = [
      {
        key = "=";
        mode = "n";
        action = ":lua vim.lsp.buf.format()<Cr>";
      }
      {
        key = "<C-c>";
        mode = "n";
        action = "gcc";
        noremap = false;
      }
      {
        key = "<C-c>";
        mode = "v";
        action = "gc";
        noremap = false;
      }
      {
        key = "<Tab>";
        mode = "n";
        action = "<C-w>";
      }
      {
        key = "<C-i>";
        mode = "n";
        action = "<C-i>";
      }
      {
        key = "<Esc>";
        mode = "t";
        action = "<C-\\><C-n>";
      }
      {
        key = "zz";
        mode = "n";
        action = "za";
      }
      {
        key = "za";
        mode = "n";
        action = "zA";
      }
      {
        key = "<C-f>";
        mode = "n";
        action = ":lua vim.lsp.buf.hover()<Cr>";
      }
      {
        key = "<F2>";
        mode = "n";
        action = ":lua vim.lsp.buf.rename()<Cr>";
      }
      {
        key = "<leader>a";
        mode = "n";
        action = ":lua vim.lsp.buf.code_action()<Cr>";
      }
      {
        key = "<C-x>";
        mode = "n";
        action = ":noh<Cr>";
      }
      {
        key = "<leader>e";
        mode = "n";
        action = ":Vexplore<Cr>";
      }
      {
        key = "qq";
        mode = "n";
        action = ":Bdelete!<Cr>";
      }
    ];
    filetree.nvimTree = {
      enable = true;
      setupOpts.disable_netrw = true;
      mappings.toggle = "<leader>tt";
      openOnSetup = false;
      setupOpts.on_attach = lib.generators.mkLuaInline ''
        function(bufnr)
          local api = require("nvim-tree.api")
          api.map.on_attach.default(bufnr)
          vim.keymap.del("n", "<Tab>", { buffer = bufnr })
        end
      '';
    };
    terminal.toggleterm = {
      enable = true;
      mappings = {
        open = "<C-space>";
      };
      setupOpts = {
        direction = "vertical";
      };
      lazygit = {
        enable = true;
        mappings = {
          open = "<leader>git";
        };
      };
    };
    formatter.conform-nvim.enable = true;
    diagnostics = {
      enable = true;
      config = {
        virtual_lines = true;
      };
      presets = {
        deadnix.enable = true;
      };
    };
    telescope = {
      enable = true;
      mappings = {
        diagnostics = "<leader>fd";
      };
    };
    undoFile.enable = true;
    autocomplete.nvim-cmp = {
      enable = true;
      mappings = {
        close = "<C-c>";
        next = "<C-j>";
        previous = "<C-k>";
        confirm = "<Tab>";
      };
    };
    lsp = {
      enable = true;
      mappings = {
        goToDefinition = "gd";
      };
      servers.nixd = {
        cmd = lib.mkForce [
          (lib.getExe pkgs.nixd)
          "--semantic-tokens=true"
        ];
        settings.nixd.formatting.command = [ (lib.getExe pkgs.nixfmt) ];
      };
    };
    treesitter = {
      indent.enable = true;
      autotagHtml = true;
    };
    autopairs.nvim-autopairs.enable = true;
    options = {
      shiftwidth = 2;
      foldlevel = 99;
      foldlevelstart = 99;
      scrolloff = 18;
      sidescrolloff = 10;
      mouse = "";
    };
    git = {
      gitsigns.enable = true;
      vim-fugitive.enable = true;
    };
    languages = {
      enableTreesitter = true;
      enableFormat = true;
      enableDAP = true;

      clang = {
        enable = true;
        cHeader = true;
      };
      nix = {
        enable = true;
        lsp.servers = [ "nixd" ];
      };
      go.enable = true;
      rust.enable = true;
      python.enable = true;
      lua = {
        enable = true;
        extensions.lazydev.enable = true;
      };
      java.enable = true;
      fish.enable = true;
      bash.enable = true;
      csharp.enable = true;
      json.enable = true;
    };
    luaConfigRC.theme = "vim.cmd([[${builtins.readFile ./theme.vim}]])";
    statusline.lualine = {
      enable = true;
      setupOpts.sections.lualine_b = [
        {
          "@1" = "filename";
          path = 1;
          separator.right = "";
        }
      ];
      setupOpts.sections.lualine_y = [ ];
      setupOpts.sections.lualine_z = [ ];
    };
    ui.borders = {
      enable = true;
      globalStyle = "shadow"; # Options: "none", "single", "double", "rounded", "solid", "shadow"
    };
    ui.colorizer = {
      enable = true;
    };
    ui.nvim-ufo = {
      enable = true;
    };
    clipboard = {
      enable = true;
      registers = "unnamed";
      providers.wl-copy.enable = true;
    };
    tabline.nvimBufferline = {
      enable = true;
      mappings = {
        cycleNext = "cl";
        cyclePrevious = "ch";
        closeCurrent = "qq";
      };
      setupOpts.options = {
        show_buffer_close_icons = false;
      };
    };
    extraLuaFiles = [ ./commands.lua ];
  };
}
