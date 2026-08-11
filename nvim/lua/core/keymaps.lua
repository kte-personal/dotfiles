local keymap = vim.keymap.set
local opts = { noremap = true, silent = true }

keymap('n', '<leader>pv', '<cmd>Ex<CR>', { desc = 'Go to netrw' })

-- Vulkan html docs when shift k is pressed
vim.api.nvim_create_autocmd("Filetype",{
    pattern = { "c" },
    callback = function()
        keymap("n", "K", function()
            local word = vim.fn.expand("<cword>")

            local doc_path = vim.fn.expand("~/.local/share/vulkan/man/html/") .. word .. ".html"

            if vim.fn.filereadable(doc_path) == 1 then
                vim.cmd("botright vnew")
                vim.cmd("read !w3m -dump " .. doc_path)

                vim.bo.filetype = "c"
                    
                vim.bo.modified = false
                vim.bo.modifiable = false
                vim.cmd("normal! gg")
            else
                vim.cmd("Man " .. word)
            end
        end, { buffer = true, silent = true })
    end
})
