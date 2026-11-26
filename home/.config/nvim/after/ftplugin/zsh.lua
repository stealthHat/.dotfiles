vim.api.nvim_buf_create_user_command(0, "ZshHelp", function(opts)
  vim.api.nvim_open_win(0, true, { relative = "cursor", row = 1, col = 0, width = 80, height = 15, border = "rounded" })
  local heading = [[\C^\s\{1,8}]] .. opts.args .. [[\%(\s\+[(<[-].*\|\s\+See the section .*\)\?$]]
  for _, page in ipairs { "zshoptions", "zshparam", "zshbuiltins", "zshcompsys" } do
    vim.cmd("hide Man " .. page)
    if vim.fn.search(heading) > 0 then
      local see = (vim.fn.getline "." .. vim.fn.getline(vim.fn.line "." + 1)):match "See the section .- in (zsh%l+)%(1%)"
      if see then
        vim.cmd("hide Man " .. see)
        vim.fn.search(heading)
      end
      vim.cmd.normal { "zt", bang = true }
      return
    end
  end
  vim.cmd.close()
  pcall(vim.cmd.Man, opts.args)
end, { nargs = 1 })
vim.bo.keywordprg = ":ZshHelp"
