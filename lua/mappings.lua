require "nvchad.mappings"

local map = vim.keymap.set

-- CTRL-H as backspace in Insert and Command-line modes
map("!", "<C-h>", "<BS>")

local abbrev = vim.cmd.abbrev
abbrev("w!!", "<cmd>w !sudo -A tee %<CR>")

map("n", ";", ":", { desc = "enter command mode", nowait = true })

map("n", "<leader>gs", "<cmd>Git<CR>", { desc = "Toggle git status" })
map("n", "<leader>gb", "<cmd>Git blame<CR>", { desc = "Toggle git blame" })

map("n", "<S-Left>",  "<cmd>vertical resize -5<CR>", { desc = "Decrease window width" })
map("n", "<S-Right>", "<cmd>vertical resize +5<CR>", { desc = "Increase window width" })
map("n", "<S-Up>",    "<cmd>resize +5<CR>",          { desc = "Increase window height" })
map("n", "<S-Down>",  "<cmd>resize -5<CR>",          { desc = "Decrease window height" })

map("n", "<C-s>", ":%s/<C-R><C-W>//gc<Left><Left><Left>", { desc = "Search & replace word under cursor" })
map("v", "<C-s>", "y:%s/\\v<C-R>=escape(@\", '.*/\\[]^$+?\\|{}()')<CR>//gc<Left><Left><Left>", { desc = "Search & replace selection" })

map("n", "<leader>?", vim.diagnostic.open_float, { desc = "Show diagnostic info", silent = true })

map("n", "<leader>mdpt", "<cmd>MarkdownPreviewToggle<CR>", { desc = "Toggle Markdown Preview" })
map("n", "<leader>mdp0", "<cmd>MarkdownPreviewStop<CR>", { desc = "Markdown Preview Stop" })
map("n", "<leader>mdp1", "<cmd>MarkdownPreview<CR>", { desc = "Markdown Preview Start" })

map("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "LSP Code Action" })

-- fzf-lua (replaces NvChad default Telescope mappings)
map("n", "<leader>ff", "<cmd>FzfLua files<cr>", { desc = "fzf find files" })
map("n", "<leader>fa", "<cmd>FzfLua files fd_opts='--color=never --type f --hidden --no-ignore --follow'<cr>", { desc = "fzf find all files" })
map("n", "<leader>fw", "<cmd>FzfLua live_grep<cr>", { desc = "fzf live grep" })
map("n", "<leader>fb", "<cmd>FzfLua buffers<cr>", { desc = "fzf buffers" })
map("n", "<leader>fh", "<cmd>FzfLua help_tags<cr>", { desc = "fzf help tags" })
map("n", "<leader>fo", "<cmd>FzfLua oldfiles<cr>", { desc = "fzf oldfiles" })
map("n", "<leader>fz", "<cmd>FzfLua lgrep_curbuf<cr>", { desc = "fzf find in current buffer" })
map("n", "<leader>ma", "<cmd>FzfLua marks<cr>", { desc = "fzf marks" })
map("n", "<leader>cm", "<cmd>FzfLua git_commits<cr>", { desc = "fzf git commits" })
map("n", "<leader>gt", "<cmd>FzfLua git_status<cr>", { desc = "fzf git status" })

map("n", "[f", "<cmd>colder<CR>", { desc = "Quickfix stack older" })
map("n", "]f", "<cmd>cnewer<CR>", { desc = "Quickfix stack newer" })

map("n", "<leader>ko", "<cmd>%bd | e# | bd#<CR>", { desc = "Close all other buffers" })
