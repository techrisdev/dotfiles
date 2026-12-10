return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false, -- the current main branch does not support lazy-loading
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter").setup({
        install_dir = vim.fn.stdpath("data") .. "/site",
      })
      require("nvim-treesitter").install({
        "bash", "c", "cpp", "css", "html", "java", "javascript", "json", "lua",
        "markdown", "markdown_inline", "python", "query", "regex", "swift", "tsx",
        "typescript", "vim", "vimdoc", "yaml", "toml", "xml", "fish",
      })
      vim.api.nvim_create_autocmd("FileType", {
        pattern = {
          "bash", "c", "cpp", "css", "html", "java", "javascript", "json", "lua",
          "markdown", "python", "query", "regex", "swift", "typescript", "typescriptreact",
          "vim", "yaml", "toml", "xml", "fish",
        },
        callback = function(args)
          pcall(vim.treesitter.start, args.buf)
        end,
      })
    end,
  },
}
