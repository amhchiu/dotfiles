if vim.g.vscode then
  local vscode = require('vscode')

  -- Folding
  vim.keymap.set('n', 'za', function() vscode.action('editor.toggleFold') end)
  vim.keymap.set('n', 'zc', function() vscode.action('editor.fold') end)
  vim.keymap.set('n', 'zo', function() vscode.action('editor.unfold') end)
  vim.keymap.set('n', 'zM', function() vscode.action('editor.foldAll') end)
  vim.keymap.set('n', 'zR', function() vscode.action('editor.unfoldAll') end)

  -- Diagnostics
  vim.keymap.set('n', '[d', function() vscode.action('editor.action.marker.prev') end, { desc = 'Diag: Prev' })
  vim.keymap.set('n', ']d', function() vscode.action('editor.action.marker.next') end, { desc = 'Diag: Next' })
  vim.keymap.set('n', 'gl', function() vscode.action('editor.action.showHover') end, { desc = 'Diag: Open float/hover' })

  -- Optional: VS Code native equivalents for your fzf and format keymaps
  vim.keymap.set('n', '<leader>ff', function() vscode.action('workbench.action.quickOpen') end, { desc = 'Find files' })
  vim.keymap.set('n', '<leader>fg', function() vscode.action('workbench.action.findInFiles') end, { desc = 'Live grep' })
  vim.keymap.set('n', '<leader>mp', function() vscode.action('editor.action.formatDocument') end, { desc = 'Format file' })
end

if not vim.g.vscode then
  local map = vim.keymap.set
  local opts = { noremap = true, silent = true }

  -- diagnostics
  map('n', 'gl', vim.diagnostic.open_float, { silent = true, desc = 'Diag: Open float' })
  map('n', '[d', function() vim.diagnostic.jump({count = -1, float = true}) end, { silent = true, desc = 'Diag: Prev' })
  map('n', ']d', function() vim.diagnostic.jump({count = 1, float = true}) end, { silent = true, desc = 'Diag: Next' })

  -- fzf-lua: File searching
  map('n', '<leader>ff', function() require("fzf-lua").files() end, { silent = true, desc = 'Find files' })
  map('n', '<leader>fg', function() require("fzf-lua").live_grep() end, { silent = true, desc = 'Live grep' })
  map('n', '<leader>fb', function() require("fzf-lua").buffers() end, { silent = true, desc = 'Buffers' })
  map('n', '<leader>fl', function() require("fzf-lua").blines() end, { silent = true, desc = 'Buffer lines' })
  map('n', '<leader>fc', function() require("fzf-lua").commands() end, { silent = true, desc = 'Commands' })

  -- List and fuzzy find diagnostics in the current document (buffer)
  map('n', '<leader>fd', function()
    require('fzf-lua').diagnostics_document()
  end, { silent = true, desc = 'Diag: Document (fzf)' })
  
  -- Maps 'leader + ca' to open the available code actions / autofixes
  map('n', '<leader>ca', vim.lsp.buf.code_action, { desc = "LSP Code Action" })

  -- formatter
  map({ "n", "v" }, "<leader>mp", function()
    require('conform').format({
      lsp_fallback = true,
      async = false,
      timeout_ms = 500,
    })
  end, { silent = true, desc = "Format file or range (in visual mode)" })
end
