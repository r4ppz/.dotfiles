local servers = require("configs.servers.servers")

return {
  {
    "neovim/nvim-lspconfig",
    event = "FileType",

    config = function()
      -- Temporary fix for floating window messed up height.
      if not vim.g.lsp_float_height_fixed then
        vim.g.lsp_float_height_fixed = true

        local orig_open_floating_preview = vim.lsp.util.open_floating_preview

        ---@diagnostic disable-next-line: duplicate-set-field
        vim.lsp.util.open_floating_preview = function(contents, syntax, opts)
          opts = opts or {}

          if
            syntax == "markdown"
            and not opts.height
            and vim.lsp.util._normalize_markdown
            and vim.lsp.util._make_floating_popup_size
          then
            local calc_opts = vim.tbl_deep_extend("force", {}, opts)

            local width = vim.lsp.util._make_floating_popup_size(contents, calc_opts)
            local normalized = vim.lsp.util._normalize_markdown(contents, { width = width })

            calc_opts.wrap_at = opts.wrap_at or vim.api.nvim_win_get_width(0)
            local _, height = vim.lsp.util._make_floating_popup_size(normalized, calc_opts)

            opts = vim.tbl_deep_extend("force", {}, opts, { height = math.max(1, height) })
          end

          return orig_open_floating_preview(contents, syntax, opts)
        end
      end

      local capabilities = vim.lsp.protocol.make_client_capabilities()
      capabilities.workspace = capabilities.workspace or {}

      -- Enable filewatcher capability
      capabilities.workspace.didChangeWatchedFiles = {
        dynamicRegistration = true,
      }

      capabilities.textDocument.completion.completionItem = {
        documentationFormat = {
          "markdown",
          "plaintext",
        },
        snippetSupport = true,
        preselectSupport = true,
        insertReplaceSupport = true,
        labelDetailsSupport = true,
        deprecatedSupport = true,
        commitCharactersSupport = true,
        tagSupport = { valueSet = { 1 } },
        resolveSupport = {
          properties = {
            "documentation",
            "detail",
            "additionalTextEdits",
          },
        },
      }

      vim.diagnostic.config({
        virtual_text = false,
        signs = false,
        underline = false,
        update_in_insert = false,

        float = {
          max_width = 70,
        },
      })

      vim.lsp.document_color.enable(false, nil, { style = "virtual" })

      vim.lsp.config("*", {
        capabilities = capabilities,
        root_markers = { ".git" },
      })

      servers.setup(capabilities)

      for _, s in ipairs(servers.lsp_list) do
        vim.lsp.enable(s)
      end
    end,
  },

  {
    "folke/trouble.nvim",
    event = "LspAttach",
    opts = {
      auto_close = true,
      focus = true,
      warn_no_results = false,
      keys = {
        ["<cr>"] = "jump_close",
      },
    },
  },

  {
    "r4ppz/lspeek.nvim",
    event = "LspAttach",
    dev = true,
    opts = {
      -- 90% of the time its the same location :/
      select_first = true,

      keymaps = {
        enter = { "<CR>", "o" },
      },

      window = {
        width = 60,
        height = 12,
      },
    },
  },
}
