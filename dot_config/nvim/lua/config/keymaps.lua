-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Toggle comment on current line with <leader>gcc
vim.keymap.set("n", "<leader>gcc", "gcc", { remap = true, desc = "Toggle comment line" })

-- Toggle comment with motion or visual selection using <leader>gc
vim.keymap.set({ "n", "x" }, "<leader>gc", "gc", { remap = true, desc = "Toggle comment" })

-- 1. Tell Neovim to treat 'dot_zshrc' (and similar dotfiles) as zsh files
vim.filetype.add({
  pattern = {
    ["dot_zshrc"] = "zsh",
    ["dot_bashrc"] = "bash",
    ["dot_.*shrc"] = "sh",
  },
})

-- 2. Fallback: automatically set commentstring to '#' for any shell/zsh files if empty
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "sh", "bash", "zsh" },
  callback = function()
    if vim.bo.commentstring == "" then
      vim.bo.commentstring = "# %s"
    end
  end,
})
