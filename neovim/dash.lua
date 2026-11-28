return {
  "folke/snacks.nvim",
  opts = {
    dashboard = {
      preset = {
        header = [[
    ██ ▄▄           ▄▄          
   ██ ██  ▀▀        ██          
  ██ ▀██▀ ██  ▄█▀▀▀ ████▄ ▄█▀█▄ 
 ██   ██  ██  ▀███▄ ██ ██ ██▄█▀ 
██    ██  ██▄ ▄▄▄█▀ ██ ██ ▀█▄▄▄ 
]],
      },
    },
  },
  config = function(_, opts)
    require("snacks").setup(opts)
    local function set_header_hl()
      vim.api.nvim_set_hl(0, "SnacksDashboardHeader", { fg = "#78a0f7", bold = true })
      vim.api.nvim_set_hl(0, "SnacksDashboardIcon", { fg = "#78a0f7" })
      vim.api.nvim_set_hl(0, "SnacksDashboardKey", { fg = "#78a0f7" })
      vim.api.nvim_set_hl(0, "SnacksDashboardDesc", { fg = "#78a0f7" })
      vim.api.nvim_set_hl(0, "SnacksDashboardFooter", { fg = "#78a0f7" })
      vim.api.nvim_set_hl(0, "SnacksDashboardSpecial", { fg = "#78a0f7" })
    end
    set_header_hl()
    vim.api.nvim_create_autocmd("ColorScheme", { callback = set_header_hl })
  end,
}
