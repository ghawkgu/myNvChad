local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    css = { "prettier" },
    html = { "prettier" },
    vue = { "prettier" },
    typescript = { "prettier" },
    javascript = { "prettier" },
    typescriptreact = { "prettier" },
    javascriptreact = { "prettier" },
    json = { "prettier" },
    yaml = { "prettier" },
    markdown = { "prettier" },

    c = { "clang_format" },
    cpp = { "clang_format" },
    cmake = { "gersemi" },
    python = { "ruff_organize_imports", "ruff_format" },
    go = { "goimports", "gofumpt" },
    ruby = { "rubyfmt" },
    -- dart uses dartls via lsp_format = "fallback"
  },

  default_format_opts = {
    lsp_format = "fallback",
  },
}

return options
