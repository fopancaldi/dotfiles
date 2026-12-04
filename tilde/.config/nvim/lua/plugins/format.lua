return {
  "stevearc/conform.nvim",
  event = { "BufReadPre", "BufNewFile" },
  keys = {
    {
      "<leader>ff",
      function()
        require("conform").format({
          lsp_fallback = true,
          async = false,
          timeout_ms = 5000,
        })
      end,
      desc = "Format file or range (in visual mode)",
    },
  },
  opts = {
    formatters_by_ft = {
      bash = { "beautysh" },
      cmake = { "cmakefmt" },
      -- cpp = { "clang-format" },
      -- cu = { "clang-format" },
      fortran = { "fprettify" },
      haskell = { "ormolu" },
      json = { "prettier" },
      jsonc = { "prettier" },
      lua = { "stylua" },
      markdown = { "prettier" },
      nix = { "alejandra" },
      py = { "ruff" },
      rust = { "rustfmt" },
      sh = { "beautysh" },
      -- texlab already handles formatting
      typst = { "tinymist" },
      yaml = { "prettier" },
    },
    formatters = {
      cmakefmt = {
        command = "cmakefmt",
        args = { "--stdin-path", "$FILENAME", "-" },
        stdin = true,
      },
      fprettify = {
        prepend_args = { "--indent=2" },
      },
    },
    format_on_save = {
      lsp_fallback = true,
      async = false,
      timeout_ms = 2000,
    },
  },
}
