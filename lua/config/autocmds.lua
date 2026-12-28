-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- ノーマルモードで fcitx5 が ON のままだと hjkl などが IME に食われる。
-- 挿入/コマンドラインを抜けたとき、および nvim にフォーカスが戻ったときに IME を OFF にする。
if vim.fn.executable("fcitx5-remote") == 1 then
  local function ime_off()
    vim.system({ "fcitx5-remote", "-c" })
  end
  local group = vim.api.nvim_create_augroup("ime_auto_off", { clear = true })
  vim.api.nvim_create_autocmd({ "InsertLeave", "CmdlineLeave" }, { group = group, callback = ime_off })
  vim.api.nvim_create_autocmd("FocusGained", {
    group = group,
    callback = function()
      if vim.fn.mode() == "n" then
        ime_off()
      end
    end,
  })
  ime_off()
end
