return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        kotlin_language_server = { enabled = false },
        kotlin_lsp = {},
      },
    },
  },
  {
    "mason-org/mason.nvim",
    opts = { ensure_installed = { "kotlin-lsp", "kotlin-debug-adapter" } },
  },
  {
    "mfussenegger/nvim-dap",
    optional = true,
    opts = function()
      local dap = require("dap")
      dap.adapters.kotlin = dap.adapters.kotlin
        or {
          type = "executable",
          command = "kotlin-debug-adapter",
          options = { auto_continue_if_many_stopped = false },
        }

      dap.configurations.kotlin = {
        {
          type = "kotlin",
          request = "attach",
          name = "Adjuntar a JVM (5005)",
          hostName = "localhost",
          port = 5005,
          timeout = 10000,
          args = {},
          projectRoot = vim.fn.getcwd,
        },
      }
    end,
  },
}
