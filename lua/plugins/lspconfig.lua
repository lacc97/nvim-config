return {
  {
    "nvim-lspconfig",
    opts = function(_, opts)
      opts.inlay_hints = vim.tbl_deep_extend("force", opts.inlay_hints or {}, { enabled = false })

      -- Configure servers, but don't enable them so LSP doesn't start automatically.
      -- Start a server on demand with `:lsp enable` (or `:lsp enable <server>`).
      opts.setup = opts.setup or {}
      opts.setup["*"] = function(server, server_opts)
        vim.lsp.config(server, server_opts)
        return true -- also exclude from mason-lspconfig's automatic enable
      end

      -- Prevent mason-lspconfig from auto-enabling other installed servers.
      local mason_lspconfig = require("mason-lspconfig")
      local setup = mason_lspconfig.setup
      mason_lspconfig.setup = function(mlsp_opts)
        mlsp_opts.automatic_enable = false
        return setup(mlsp_opts)
      end

      return opts
    end,
  },
}
