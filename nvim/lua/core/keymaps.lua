local keymap = vim.keymap.set
local opts = { noremap = true, silent = true }

keymap('n', '<leader>pv', '<cmd>Ex<CR>', { desc = 'Go to netrw' })
