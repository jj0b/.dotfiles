-- Give markdownlint-cli2 a base config (../../markdownlint.yaml) everywhere.
-- A repo's own .markdownlint* file still overrides it.
local config = vim.fn.stdpath("config") .. "/markdownlint.yaml"

return {
  {
    "mfussenegger/nvim-lint",
    optional = true,
    opts = {
      linters = {
        ["markdownlint-cli2"] = { prepend_args = { "--config", config } },
      },
    },
  },
  {
    "stevearc/conform.nvim",
    optional = true,
    opts = {
      formatters = {
        ["markdownlint-cli2"] = { prepend_args = { "--config", config } },
      },
    },
  },
}
