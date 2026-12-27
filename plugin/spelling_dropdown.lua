-- Offer English spelling corrections after a short pause in Insert mode.
local group = vim.api.nvim_create_augroup('SpellingDropdown', { clear = true })
local revision = 0
local function cancel()
  revision = revision + 1
end

vim.api.nvim_create_autocmd({ 'InsertLeave', 'BufLeave', 'InsertCharPre' }, {
  group = group, callback = cancel,
})

vim.api.nvim_create_autocmd('TextChangedI', {
  group = group,
  callback = function()
    cancel()
    if vim.bo.buftype ~= '' or vim.b.spelling_dropdown == false then return end
    local ticket = revision
    local row, col = unpack(vim.api.nvim_win_get_cursor(0))
    local line = vim.api.nvim_get_current_line()
    if line:sub(col + 1, col + 1):match("[%w_']") then return end
    local word = line:sub(1, col):match("([%w_']+)$")
    if not word or #word < 3 or #word > 40 or word:find("[%d_]") then return end
    vim.defer_fn(function()
      if ticket ~= revision or vim.fn.mode() ~= 'i' or vim.fn.pumvisible() == 1 then return end
      local r, c = unpack(vim.api.nvim_win_get_cursor(0))
      if r ~= row or c ~= col or line ~= vim.api.nvim_get_current_line() then return end
      if vim.fn.spellbadword(word)[1] ~= word then return end
      local items = vim.fn.spellsuggest(word, 5)
      if #items == 0 then return end
      local saved = vim.o.completeopt
      vim.o.completeopt = 'menuone,noselect,noinsert'
      local ok, err = pcall(vim.fn.complete, col - #word + 1, items)
      vim.o.completeopt = saved
      if not ok then error(err) end
    end, 350)
  end,
})
