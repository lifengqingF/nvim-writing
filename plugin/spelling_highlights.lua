-- Enable Neovim's built-in spelling highlights in normal editing windows.
vim.opt_global.spell = true
for _, win in ipairs(vim.api.nvim_list_wins()) do
  local buf = vim.api.nvim_win_get_buf(win)
  if vim.bo[buf].buftype == '' then
    vim.wo[win].spell = true
  end
end
