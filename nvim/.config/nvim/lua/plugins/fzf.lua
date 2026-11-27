return {
  "ibhagwan/fzf-lua",
  version = "*",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  opts = {
    winopts = {
      width = 0.5,
      height = 0.5,
      row = 0,
      preview = {
        layout = 'vertical',
      }
    }
  },
  config = function(_, opts)
    local fzf = require("fzf-lua")
    fzf.setup(opts)
    fzf.register_ui_select()
  end,
}
