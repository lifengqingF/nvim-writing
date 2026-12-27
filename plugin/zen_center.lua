-- Keep the cursor centered in zen-mode's floating window, including at line 1.
local api = vim.api
local function install()
  local ok, view = pcall(require, 'zen-mode.view')
  if not ok or view.center_installed then return end
  view.center_installed = true
  local original = view.fix_layout
  local function center(resize)
    local win = view.win
    if not view.is_open() or win ~= api.nvim_get_current_win() then return end
    if resize then original(true) end
    local layout = view.layout(view.opts)
    local mid = math.floor((layout.height - 1) / 2)
    vim.wo[win].scrolloff = 0
    local line = vim.fn.line('.')
    local top = math.max(1, line - mid)
    if api.nvim_win_get_height(win) < layout.height and (top > 1 or vim.fn.line('w0') > 1) then
      api.nvim_win_set_height(win, layout.height)
    end
    local function place()
      vim.fn.winrestview({topline = top, topfill = 0})
      return vim.fn.winline() - 1
    end
    local offset = place()
    -- Account for folded and wrapped text in screen rows.
    while offset < mid and top > 1 do
      local prev = vim.fn.foldclosed(top - 1)
      top = prev == -1 and top - 1 or prev
      offset = place()
    end
    while offset > mid and top < line do
      local last = vim.fn.foldclosedend(top)
      top = last == -1 and top + 1 or last + 1
      offset = place()
    end
    local gap = math.max(0, mid - offset)
    local row = layout.row + gap
    if api.nvim_win_get_position(win)[1] ~= row or api.nvim_win_get_height(win) ~= layout.height - gap then
      api.nvim_win_set_config(win, {relative='editor', row=row, col=layout.col, height=layout.height-gap})
      place()
    end
  end
  view.fix_layout = center
  local group = api.nvim_create_augroup('ZenCenter', {clear=true})
  api.nvim_create_autocmd({'CursorMovedI','TextChangedI','TextChanged','BufWinEnter','WinScrolled'}, {
    group=group, callback=function() center(false) end
  })
  center(false)
end
if vim.v.vim_did_enter == 1 then install()
else vim.api.nvim_create_autocmd('VimEnter', {once=true, callback=install}) end


