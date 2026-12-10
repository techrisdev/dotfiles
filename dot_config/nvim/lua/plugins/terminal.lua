return {
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    cmd = { "ToggleTerm", "TermExec" },
    opts = {
      size = 14,
      open_mapping = [[<C-\>]],
      hide_numbers = true,
      shade_terminals = false,
      direction = "horizontal",
      float_opts = { border = "rounded", winblend = 0 },
    },
  },
}
