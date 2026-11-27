return {
  "amhchiu/opencode-ask.nvim",
  dir = vim.fn.expand("~/projects/nvim-plugins/opencode-ask.nvim"),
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

    -- Toggleable opencode mini answer viewer.
    viewer = {
      keymap = "<leader>ot", -- Normal-mode toggle; false disables it.
      layout = "float", -- "float", "right", or "bottom".
      position = "bottom-right", -- "center", "top", "bottom", "left", "right", "top-left", "top-right", "bottom-left", "bottom-right"
      width = 0.8, -- Fraction in (0, 1] or an integer > 1 columns.
      height = 0.3, -- Fraction in (0, 1] or an integer > 1 rows.
      border = "rounded", -- Floating viewer only.
      winblend = 0, -- Floating viewer only.
      auto_open = false, -- Open after a question is sent.
      start_insert = false, -- Enter terminal mode on open.
    },
  },
}
