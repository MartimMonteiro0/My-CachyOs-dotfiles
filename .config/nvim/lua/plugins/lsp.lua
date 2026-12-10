return {
  {
    "folke/lazydev.nvim",
    ft = "lua",
    opts = {
      library = {
        { path = "${3rd}/luv/library", words = { "vim%.uv" } },
      },
    },
  },
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      {
        "mason-org/mason.nvim",
        cmd = "Mason",
        opts = {
          ui = { border = "rounded" },
        },
      },
      {
        "mason-org/mason-lspconfig.nvim",
        opts = {
          -- Minimalista: instala apenas lua_ls por defeito; adiciona outros quando precisares via :Mason
          ensure_installed = {
            "lua_ls",
          },
          automatic_enable = true,
        },
      },
      "saghen/blink.cmp",
    },
    config = function()
      local capabilities = require("blink.cmp").get_lsp_capabilities()
      vim.lsp.config("*", {
        capabilities = capabilities,
        root_markers = { ".git" },
      })

      -- Ativa LSPs que já tenhas instalados no sistema (ex: rust-analyzer via rustup/cargo)
      if vim.fn.executable("rust-analyzer") == 1 then
        vim.lsp.enable("rust_analyzer")
      end

      vim.diagnostic.config({
        virtual_text = true,
        severity_sort = true,
        float = {
          style = "minimal",
          border = "rounded",
          source = "if_many",
          header = "",
          prefix = "",
        },
        signs = {
          text = {
            [vim.diagnostic.severity.ERROR] = "✘",
            [vim.diagnostic.severity.WARN] = "▲",
            [vim.diagnostic.severity.HINT] = "⚑",
            [vim.diagnostic.severity.INFO] = "»",
          },
        },
      })

      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("user-lsp-attach", { clear = true }),
        callback = function(args)
          local map = function(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = args.buf, desc = "LSP: " .. desc })
          end

          map("n", "K", vim.lsp.buf.hover, "Documentação")
          map("n", "gd", vim.lsp.buf.definition, "Ir para definição")
          map("n", "gD", vim.lsp.buf.declaration, "Ir para declaração")
          map("n", "gi", vim.lsp.buf.implementation, "Ir para implementação")
          map("n", "go", vim.lsp.buf.type_definition, "Ir para tipo")
          map("n", "gr", vim.lsp.buf.references, "Ver referências")
          map("n", "gs", vim.lsp.buf.signature_help, "Assinatura da função")
          map("n", "gl", vim.diagnostic.open_float, "Ver erro da linha")
          map("n", "<F2>", vim.lsp.buf.rename, "Renomear símbolo")
          map("n", "<leader>rn", vim.lsp.buf.rename, "Renomear símbolo")
          map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, "Ações de código")
          map({ "n", "v" }, "<leader>fm", function()
            vim.lsp.buf.format({ async = true })
          end, "Formatar ficheiro")

          -- Mostra automaticamente o popup de erro/aviso quando paras o cursor sobre um diagnóstico
          vim.api.nvim_create_autocmd("CursorHold", {
            buffer = args.buf,
            callback = function()
              vim.diagnostic.open_float(nil, { focus = false, scope = "cursor" })
            end,
          })
        end,
      })
    end,
  },
}
