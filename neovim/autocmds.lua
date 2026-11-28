local function make_transparent()
  for _, group in ipairs({
    "Normal",
    "NormalNC",
    "NormalFloat",
    "SignColumn",
    "EndOfBuffer",
  }) do
    vim.api.nvim_set_hl(0, group, { bg = "NONE" })
  end
end

vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "catppuccin",
  callback = make_transparent,
})

if vim.g.colors_name == "catppuccin" then
  make_transparent()
end
