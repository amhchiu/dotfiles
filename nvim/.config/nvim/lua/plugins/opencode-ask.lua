return {
  -- dir = '~/projects/nvim-plugins/opencode-ask.nvim'
  "amhchiu/opencode-ask.nvim",
  branch = "main",
  main = "opencode_ask",
  lazy = false,
  opts = {
    -- Pin one session instead of using the per-project session picker.
    -- session = "ses_...",

    keymap = "<leader>oq",
    save = true,

    -- Any other value falls back to vim.ui.select.
    picker = "fzf-lua",

    state_path = vim.fn.stdpath("state") .. "/opencode-ask/sessions.json",

    api = {
      command = "opencode",
      timeout = 15000,
    },

    ui = {
      width = 60,
      height = 1,
      border = "rounded", -- "none" omits the title and border cells.
      position = "selection", -- "selection" or "center".
      winblend = 0,
    },
  },
}
