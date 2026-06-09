return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main", -- FIXED: Changed from 'version' to 'branch'
    build = ":TSUpdate",
    config = function()
      -- Modern Neovim 0.12+ way to automatically enable Treesitter 
      -- for highlighting and indentation on file load
      vim.api.nvim_create_autocmd("FileType", {
        callback = function()
          pcall(vim.treesitter.start)
        end,
      })

      -- Optional: Neovim 0.12 natively enables basic indentation, 
      -- but you can force expr-based tree-sitter indenting globally like this:
      vim.o.indentexpr = "v:lua.vim.treesitter.indent()"
    end,
  },
}
