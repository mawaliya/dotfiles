return {
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        python = { "ruff_format", "ruff_organize_imports" },
        go = { "goimports", "gofmt" },
        json = { "prettier" },
        yaml = { "prettier" },
        toml = { "taplo" },
      },
    },
  },
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = { "ruff", "goimports", "gofumpt", "prettier", "taplo" },
    },
  },
}
