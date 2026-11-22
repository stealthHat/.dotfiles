vim.api.nvim_buf_create_user_command(0, "ZshHelp", function(opts)
  vim.api.nvim_open_win(0, true, { relative = "cursor", row = 1, col = 0, width = 80, height = 15, border = "rounded" })
  for _, page in ipairs { "zshoptions", "zshparam" } do
    vim.cmd("hide Man " .. page)
    if vim.fn.search([[\C^\s\+]] .. opts.args .. [[\%(\s\+[(<].*\)\?$]]) > 0 then
      vim.cmd.normal { "zt", bang = true }
      return
    end
  end
  vim.cmd.close()
  pcall(vim.cmd.Man, opts.args)
end, { nargs = 1 })
vim.bo.keywordprg = ":ZshHelp"
