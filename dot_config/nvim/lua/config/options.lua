-- Options are automatically loaded before lazy.nvim startup.
vim.env.HERDR_PANE_ID = vim.env.HERDR_PANE_ID or "remote"  -- hopefully temp rex fix
require("config.remote_clipboard").setup()

vim.opt.relativenumber = false
vim.g.autoformat = false
vim.g.lazyvim_python_lsp = "ty"
