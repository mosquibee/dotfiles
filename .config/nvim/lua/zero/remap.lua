vim.g.mapleader = " "

vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

vim.keymap.set("n", "<leader>f", vim.lsp.buf.format)
vim.keymap.set("n", "<leader>r", vim.lsp.buf.rename, { desc = "Rename variable" })

vim.keymap.set("x", "<leader>p", [["_dP]], { desc = "Paste and keep buffer" })
vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]], { desc = "Yank and keep buffer" })
vim.keymap.set("n", "<leader>Y", [["+Y]], { desc = "Yank until end of line and keep buffer" })
vim.keymap.set({ "n", "v" }, "<leader>d", [["_d]], { desc = "Delete and keep buffer" })
