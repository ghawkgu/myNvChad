-- This file needs to have same structure as nvconfig.lua
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :(

---@type ChadrcConfig
local M = {}

local highlights = require "highlights"

M.base46 = {
  -- theme = "onedark",
  -- theme = "jellybeans",
  theme = "wombat",

  -- hl_override = {
  -- 	Comment = { italic = true },
  -- 	["@comment"] = { italic = true },
  -- },
  --
  hl_override = highlights.override,
  hl_add = highlights.add,
}

local statusline = require "statusline"

M.ui = {
  statusline = statusline.override,
  tabufline = {
    modules = nil,
    order = { "treeOffset", "buffers", "tabs", },
    lazyload = false,
  },
}

M.mason = {
  pkgs = {
    -- lua
    "lua-language-server",
    "stylua",

    -- web dev
    "css-lsp",
    "html-lsp",
    "typescript-language-server",
    "vue-language-server",
    "prettier",
    "emmet-language-server",
    "json-lsp",

    -- c/cpp (gersemi installed via brew to avoid Python 3.15 source build)
    "clangd",
    "clang-format",
    "neocmakelsp",

    -- python
    "basedpyright",
    "ruff",

    -- golang
    "gofumpt",
    "goimports",
    "gopls",

    -- ruby
    "ruby-lsp",
    "rubyfmt",
  },

  -- Packages installed outside Mason (e.g. via Homebrew)
  skip = {
    "gersemi",
  },
}

return M
