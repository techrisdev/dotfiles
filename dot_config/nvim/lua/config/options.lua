local opt = vim.opt

vim.g.mapleader = " "
vim.g.maplocalleader = " "

opt.termguicolors = true
opt.background = "dark"
opt.number = true
opt.relativenumber = true
opt.signcolumn = "yes"
opt.cursorline = true
opt.wrap = false
opt.linebreak = true
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.updatetime = 250
opt.timeoutlen = 400
opt.splitright = true
opt.splitbelow = true
opt.ignorecase = true
opt.smartcase = true
opt.inccommand = "split"
opt.confirm = true
opt.undofile = true
opt.swapfile = false
opt.backup = false
opt.writebackup = false
opt.clipboard = "unnamedplus"
opt.mouse = "a"
opt.expandtab = false -- Zed setting: hard_tabs = true
opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = 4
opt.shiftround = true
opt.smartindent = true
opt.completeopt = { "menu", "menuone", "noselect" }
opt.showmode = false
opt.laststatus = 3
opt.cmdheight = 1
opt.pumheight = 12
opt.fillchars = { eob = " ", fold = " ", foldopen = "", foldclose = "", foldsep = " " }
opt.foldlevel = 99
opt.foldlevelstart = 99
opt.foldenable = true
opt.shell = "/opt/homebrew/bin/fish"
opt.shellcmdflag = "-c"

-- Keep the editor transparent so Kitty supplies the translucent/blurred background.
vim.api.nvim_create_autocmd("ColorScheme", {
  callback = function()
    local highlights = {
      Normal = { bg = "none" },
      NormalNC = { bg = "none" },
      SignColumn = { bg = "none" },
      EndOfBuffer = { bg = "none", fg = "#4c566a" },
      LineNr = { fg = "#616e88", bg = "none" },
      CursorLine = { bg = "#3b4252" },
      CursorLineNr = { fg = "#88c0d0", bold = true, bg = "#3b4252" },
      NormalFloat = { fg = "#eceff4", bg = "#3b4252" },
      FloatBorder = { fg = "#81a1c1", bg = "#3b4252" },
      Pmenu = { fg = "#eceff4", bg = "#3b4252" },
      PmenuSel = { fg = "#2e3440", bg = "#88c0d0", bold = true },
      WinSeparator = { fg = "#4c566a", bg = "none" },
      VertSplit = { fg = "#4c566a", bg = "none" },
      TelescopeNormal = { fg = "#eceff4", bg = "#3b4252" },
      TelescopeBorder = { fg = "#81a1c1", bg = "#3b4252" },
      NeoTreeNormal = { fg = "#d8dee9", bg = "none" },
      NeoTreeNormalNC = { fg = "#d8dee9", bg = "none" },
      StatusLine = { fg = "#d8dee9", bg = "#3b4252" },
      StatusLineNC = { fg = "#616e88", bg = "#2e3440" },
      TabLine = { fg = "#aebacf", bg = "#2e3440" },
      TabLineSel = { fg = "#eceff4", bg = "#434c5e", bold = true },
      TabLineFill = { bg = "#2e3440" },
    }
    for group, spec in pairs(highlights) do
      vim.api.nvim_set_hl(0, group, spec)
    end
  end,
})
