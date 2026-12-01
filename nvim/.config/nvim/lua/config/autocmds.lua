-- Drops nvim's treesitter fold refresh, which crashes on wiped codediff buffers (neovim#40290)
require("vim.treesitter._fold")
for _, autocmd in ipairs(vim.api.nvim_get_autocmds({ event = "OptionSet" })) do
  if autocmd.desc == "Refresh treesitter folds" then
    vim.api.nvim_del_autocmd(autocmd.id)
  end
end
