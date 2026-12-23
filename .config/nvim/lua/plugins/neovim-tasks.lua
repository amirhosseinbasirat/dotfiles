return {
    "Shatur/neovim-tasks",
    dependencies = {
        "nvim-lua/plenary.nvim"
    },
    config = function()
        require('tasks').setup({
            default_params = {
                cmake = {
                    cmd = 'cmake',
                    build_type = 'Debug',
                    build_kit = 'default'
                },
            }
        })

        -- CMake Task keymaps
        vim.keymap.set("n", "<leader>ct", "<cmd>Task set_module_param cmake target<cr>")
        vim.keymap.set("n", "<leader>cc", "<cmd>Task start cmake configure<cr>")
        vim.keymap.set("n", "<leader>cb", "<cmd>Task start cmake build<cr>")
        vim.keymap.set("n", "<leader>cB", "<cmd>Task start cmake build_all<cr>")
        vim.keymap.set("n", "<leader>cr", "<cmd>Task start cmake run<cr>")
        vim.keymap.set("n", "<leader>cd", "<cmd>Task start cmake debug<cr>")
        vim.keymap.set("n", "<leader>cra", "<cmd>Task set_task_param start cmake run<cr>")
    end
}
