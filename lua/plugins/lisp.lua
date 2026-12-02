vim.g.maplocalleader = ","

-- Run this command to start repl server
-- $ sbcl --eval '(ql:quickload :swank)'  --eval '(swank:create-server :dont-close t)'

local lisp_filetypes = { "clojure", "fennel", "lisp", "scheme" }

return {
  {
    "Olical/conjure",
    ft = lisp_filetypes,
    lazy = true,
    init = function()
      -- Register in init so the very first Lisp buffer receives these keymaps
      vim.api.nvim_create_autocmd("FileType", {
        pattern = lisp_filetypes,
        callback = function(args)
          vim.b[args.buf].maplocalleader = ","

          local opts = { silent = true, buffer = args.buf }
          vim.keymap.set("n", "<LocalLeader>cc", "<cmd>ConjureConnect<CR>", opts)
          vim.keymap.set("n", "<LocalLeader>rr", "<cmd>ConjureEvalRootForm<CR>", opts)
          vim.keymap.set("v", "<LocalLeader>ee", "<cmd>ConjureEval<CR>", opts)
        end,
      })
    end,
    config = function()
      -- Disable auto-closing single quote in Lisp filetypes without clobbering existing exclusions
      local npairs = require("nvim-autopairs")
      local cond = require("nvim-autopairs.conds")
      local single_quote = npairs.get_rules("'")[1]
      if single_quote then
        single_quote.not_filetypes = single_quote.not_filetypes or {}
        for _, ft in ipairs(lisp_filetypes) do
          if not vim.tbl_contains(single_quote.not_filetypes, ft) then
            table.insert(single_quote.not_filetypes, ft)
          end
        end
        single_quote:with_pair(cond.not_after_text("["))
      end
    end,
    dependencies = {
      "PaterJason/cmp-conjure",
      "windwp/nvim-autopairs",
    },
  },
  {
    "gpanders/nvim-parinfer",
    ft = { "lisp", "clojure", "fennel", "janet", "scheme" },
    config = function()
      vim.g.parinfer_mode = "smart"
    end,
  },
  {
    "PaterJason/cmp-conjure",
    lazy = true,
    config = function()
      local cmp = require("cmp")
      local config = cmp.get_config()
      table.insert(config.sources, { name = "conjure" })
      return cmp.setup(config)
    end,
  },
  {
    "HiPhish/rainbow-delimiters.nvim",
    ft = { "lisp", "clojure", "fennel", "scheme" },
    config = function()
      require("rainbow-delimiters.setup").setup({})
    end,
  },
}
