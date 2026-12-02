local overrides = require("configs.overrides")

---@type NvPluginSpec[]
local plugins = {

  -- Override plugin definition options

  -- {
  --   "neovim/nvim-lspconfig",
  --   dependencies = {
  --     -- format & linting
  --     {
  --       -- "jose-elias-alvarez/null-ls.nvim",
  --       "nvimtools/none-ls.nvim",
  --       config = function()
  --         require "configs.null-ls"
  --       end,
  --     },
  --   },
  --   config = function()
  --     -- require "nvchad.configs.lspconfig"
  --     require "configs.lspconfig"
  --   end, -- Override to setup mason-lspconfig
  -- },

  -- override plugin configs
  {
    "tpope/vim-rsi",
    lazy = false, -- Disables lazy loading completely
    priority = 1000, -- Force loads it before normal plugins
  },

  {
    "nvim-telescope/telescope.nvim",
    enabled = false,
    opts = function(_, opts)
      opts.defaults = vim.tbl_deep_extend("force", opts.defaults or {}, overrides.telescope)
    end,
  },

  {
    "ibhagwan/fzf-lua",
    event = "BufEnter",
    -- optional for icon support
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      fzf_opts = {
        ["--history"] = vim.fn.stdpath("data") .. "/fzf-lua-history",
      },

      previewers = {
        builtin = {
          limit_b = 1024 * 1024 * 20
        }
      },
    }
  },

  {
    "williamboman/mason.nvim",
    opts = overrides.mason
  },

  {
    "nvim-treesitter/nvim-treesitter",
    opts = overrides.treesitter,
  },

  -- -- 1. 把原生的 scope 彻底关掉，防止两个插件打架
  -- {
  --   "lukas-reineke/indent-blankline.nvim",
  --   opts = function(_, opts)
  --     opts.scope = { enabled = false } -- 彻底关闭原生时好时坏的 scope
  --     return opts
  --   end,
  -- },
  --
  -- -- 2. 引入 mini.indentscope 来接管当前函数作用域的高亮
  -- {
  --   "echasnovski/mini.indentscope",
  --   version = false, -- 使用最新版
  --   event = { "BufReadPost", "BufNewFile" }, -- 打开文件时稳定加载
  --   config = function()
  --     require("mini.indentscope").setup({
  --       -- 改变高亮线条的符号，"▎" 或者 "│" 看起来非常现代醒目
  --       symbol = "│",
  --       options = {
  --         border = "both",
  --         try_as_border = true, -- 把函数的 def 行和结尾行也包裹进去
  --       },
  --       draw = {
  --         -- Delay (in ms) between event and start of drawing scope indicator
  --         delay = 30,
  --
  --         -- Animation rule for scope's first drawing. A function which, given
  --         -- next and total step numbers, returns wait time (in ms). See
  --         -- |MiniIndentscope.gen_animation| for builtin options. To disable
  --         -- animation, use `require('mini.indentscope').gen_animation.none()`.
  --         animation = require('mini.indentscope').gen_animation.none(), --<function: implements constant 20ms between steps>,
  --
  --         -- Whether to auto draw scope: return `true` to draw, `false` otherwise.
  --         -- Default draws only fully computed scope (see `options.n_lines`).
  --         predicate = function(scope) return not scope.body.is_incomplete end,
  --
  --         -- Symbol priority. Increase to display on top of more symbols.
  --         priority = 2,
  --       },
  --     })
  --   end,
  -- },

  {
    "andymass/vim-matchup",
    -- event = "BufReadPost",
    -- lazy = false,
    enabled = false,
    config = function()
      vim.g.matchup_matchparen_enabled = false
      vim.g.matchup_treesitter_enabled = true
      -- vim.g.matchup_matchparen_offscreen = { method = "status" }
      --
      -- " for match highlighting only

      vim.g.matchup_delim_stopline      = 10000 -- 1500 " generally
      vim.g.matchup_matchparen_stopline = 10000 -- 400
      -- defer matching for performance
      vim.g.matchup_matchparen_deferred = true
      -- vim.g.matchup_matchparen_nomode = 'i'

      -- optional: turn off popup for large files
      vim.g.matchup_matchparen_offscreen = {}
    end,
  },

  {
    "nvim-tree/nvim-tree.lua",
    opts = overrides.nvimtree,
  },

  -- Install a plugin
  {
    "max397574/better-escape.nvim",
    event = "InsertEnter",
    config = function()
      require("better_escape").setup({
        default_mappings = false,
      })
    end,
  },

  {
    "lewis6991/gitsigns.nvim",
    opts = overrides.gitsigns,
  },

  {
    "tpope/vim-fugitive",
    lazy = false,
    cmd = {
      "G",
      "Git",
      "Gdiffsplit",
      "Gvdiffsplit",
      "Gread",
      "Gwrite",
      "Ggrep",
      "GMove",
      "GDelete",
      "GBrowse",
      "GRemove",
      "GRename",
      "Glgrep",
      "Gedit"
    },
    ft = {"fugitive"},
  },

  {
    "tpope/vim-rails",
    lazy = false,
  },

  -- {
  --   "tpope/vim-surround",
  -- },

  {
    "kylechui/nvim-surround",
    version = "*", -- Use for stability; omit to use `main` branch for the latest features
    event = "VeryLazy",
    config = function()
      require("nvim-surround").setup({
          -- Configuration here, or leave empty to use defaults
      })
    end
  },

  {
    "junegunn/vim-easy-align",
    -- event = "BufEnter",
    lazy = false,
    config = function()
      -- vnoremap <silent> <Enter> :EasyAlign<cr>
      vim.keymap.set('v', '<Enter>', ':EasyAlign<CR>')
    end
  },

  {
    "iamcco/markdown-preview.nvim",
    cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop", "MarkdownPreviewResetPlugin" },
    ft = { "markdown" },
    commit = "a923f5fc5ba36a3b17e289dc35dc17f66d0548ee",
    pin = true,
    config = function(plugin)
      -- Create the user command to clear local tracking changes
      vim.api.nvim_create_user_command("MarkdownPreviewResetPlugin", function()
        local dir = plugin.dir
        -- Run git command cleanly inside the plugin directory
        local cmd = string.format("cd %s && git reset --hard && git clean -fd", vim.fn.shellescape(dir))

        local output = vim.fn.system(cmd)
        if vim.v.shell_error == 0 then
          vim.notify("markdown-preview.nvim changes successfully reset!", vim.log.levels.INFO)
        else
          vim.notify("Failed to reset changes: " .. output, vim.log.levels.ERROR)
        end
      end, {})
    end,
    build = function(plugin)
      vim.cmd("Lazy load markdown-preview.nvim")
      vim.fn["mkdp#util#install"]()
      -- local app_dir = plugin.dir .. "/app"
      -- vim.fn.system("cd " .. app_dir .. " && npm install mermaid@latest && cp node_modules/mermaid/dist/mermaid.min.js _static/mermaid.min.js")

      -- 1. Run the standard app initialization via npm or yarn
      vim.fn.system({ "npm", "install" })

      -- 2. Determine the path to the internal static asset directory
      local static_dir = plugin.dir .. "/app/_static/"
      local target_file = static_dir .. "mermaid.min.js"

      -- 3. Fetch the absolute latest stable version from the jsDelivr CDN
      local cdn_url = "https://cdn.jsdelivr.net/npm/mermaid@latest/dist/mermaid.min.js"

      -- 4. Download and overwrite the outdated file seamlessly
      if vim.fn.executable("curl") == 1 then
        vim.fn.system({ "curl", "-sL", cdn_url, "-o", target_file })
      elseif vim.fn.executable("wget") == 1 then
        vim.fn.system({ "wget", "-q", cdn_url, "-O", target_file })
      end
    end,
  },

  -- config-local enables project-specific config
  -- For example, to add the clangd config to .cland.lua to project root dir.
  --
  -- local lspconfig = require "lspconfig"
  --
  -- lspconfig.clangd.setup {
  --   cmd = {
  --     "clangd",
  --     "--pretty",
  --     "--header-insertion=iwyu",
  --     "--background-index",
  --     "--suggest-missing-includes",
  --     "--query-driver=/usr/bin/arm-none-eabi-gcc",
  --     "-j=40",
  --     "--pch-storage=memory",
  --     "--clang-tidy",
  --     "--compile-commands-dir=./build/",
  --   },
  --   filetypes = { "c", "cpp", "objc", "objcpp", "cuda", "proto" },
  -- }
  {
    "klen/nvim-config-local",
    lazy = false,
    config = function()
      require("config-local").setup {
        -- Default options (optional)

        -- Config file patterns to load (lua supported)
        config_files = { ".clangd.lua", ".nvim.lua", ".nvimrc", ".exrc" },

        -- Where the plugin keeps files data
        hashfile = vim.fn.stdpath("data") .. "/config-local",

        autocommands_create = true, -- Create autocommands (VimEnter, DirectoryChanged)
        commands_create = true, -- Create commands (ConfigLocalSource, ConfigLocalEdit, ConfigLocalTrust, ConfigLocalIgnore)
        silent = false, -- Disable plugin messages (Config loaded/ignored)
        lookup_parents = false, -- Lookup config files in parent directories
      }
    end,
  },

  -- To make a plugin not be loaded
  -- {
  --   "NvChad/nvim-colorizer.lua",
  --   enabled = false
  -- },

  -- All NvChad plugins are lazy-loaded by default
  -- For a plugin to be loaded, you will need to set either `ft`, `cmd`, `keys`, `event`, or set `lazy = false`
  -- If you want a plugin to load on startup, add `lazy = false` to a plugin spec, for example
  -- {
  --   "mg979/vim-visual-multi",
  --   lazy = false,
  -- }

  -- To use a extras plugin
  -- { import = "configs.extras.symbols-outline", },

  -- To enable the blink.cmp, which is under experiment
  -- { import = "nvchad.blink.lazyspec" },
}

return plugins
