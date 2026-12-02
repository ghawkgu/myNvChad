-- Load NvChad LSP defaults (sets global capabilities, on_init, LspAttach, and lua_ls)
require("nvchad.configs.lspconfig").defaults()

-- Enable Vue TypeScript plugin for ts_ls when Mason's vue-language-server is installed
local vue_language_server_path = vim.fn.stdpath "data"
  .. "/mason/packages/vue-language-server/node_modules/@vue/language-server"

if vim.uv.fs_stat(vue_language_server_path) then
  vim.lsp.config("ts_ls", {
    init_options = {
      plugins = {
        {
          name = "@vue/typescript-plugin",
          location = vue_language_server_path,
          languages = { "vue" },
        },
      },
    },
    filetypes = { "typescript", "javascript", "javascriptreact", "typescriptreact", "vue" },
  })
end

-- Prevent basedpyright from scanning $HOME or / when opening standalone scripts
vim.lsp.config("basedpyright", {
  settings = {
    basedpyright = {
      analysis = {
        typeCheckingMode = "basic",
      },
    },
  },
  root_dir = function(bufnr, on_dir)
    local markers = {
      "pyrightconfig.json",
      "pyproject.toml",
      "setup.py",
      "setup.cfg",
      "requirements.txt",
      "Pipfile",
      ".git",
    }
    local root = vim.fs.root(bufnr, markers)
    local home = vim.env.HOME and vim.fs.normalize(vim.env.HOME) or nil
    if root and root ~= home and root ~= "/" then
      on_dir(root)
    else
      on_dir(nil)
    end
  end,
})

-- Let basedpyright handle hover while ruff focuses on linting/code actions
vim.lsp.config("ruff", {
  on_attach = function(client)
    client.server_capabilities.hoverProvider = false
  end,
})

local servers = {
  -- web
  "html",
  "cssls",
  "ts_ls",
  "vue_ls",
  "jsonls",
  "emmet_language_server",

  -- c/cpp
  "clangd",
  "neocmake",

  -- python
  "basedpyright",
  "ruff",

  -- go / ruby / dart (use nvim-lspconfig built-in defaults)
  "gopls",
  "ruby_lsp",
  "dartls",
}

vim.lsp.enable(servers)
