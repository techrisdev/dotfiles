return {
  {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    opts = {
      formatters_by_ft = {
        lua = { "stylua" },
        python = { "isort", "black" },
        javascript = { "prettierd", "prettier" },
        javascriptreact = { "prettierd", "prettier" },
        typescript = { "prettierd", "prettier" },
        typescriptreact = { "prettierd", "prettier" },
        json = { "prettierd", "prettier" },
        css = { "prettierd", "prettier" },
        html = { "prettierd", "prettier" },
        yaml = { "prettierd", "prettier" },
        markdown = { "prettierd", "prettier" },
        sh = { "shfmt" },
        c = { "clang_format" },
        cpp = { "clang_format" },
        swift = { "swiftformat" },
      },
      format_on_save = function(bufnr)
        -- Respect per-buffer opt-out and do not format Markdown automatically.
        if vim.bo[bufnr].filetype == "markdown" then return nil end
        return { timeout_ms = 3000, lsp_format = "fallback" }
      end,
    },
  },
}
