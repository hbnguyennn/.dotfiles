return {
  -- add gruvbox
  { "ellisonleao/gruvbox.nvim" },
  {
    'datsfilipe/min-theme.nvim',
    config = function()
      require('min-theme').setup({
        -- (note: if your configuration sets vim.o.background the following option will do nothing!)
        theme = 'dark',      -- String: 'dark' or 'light', determines the colorscheme used
        transparent = false, -- Boolean: Sets the background to transparent
        italics = {
          comments = false,  -- Boolean: Italicizes comments
          keywords = false,  -- Boolean: Italicizes keywords
          functions = false, -- Boolean: Italicizes functions
          strings = false,   -- Boolean: Italicizes strings
          variables = false, -- Boolean: Italicizes variables
        },
        overrides = {},      -- A dictionary of group names, can be a function returning a dictionary or a table.
      })
    end,
  },

  -- Configure LazyVim to load gruvbox
  {
    "LazyVim/LazyVim",
    opts = {
      -- colorscheme = "gruvbox",
      colorscheme = "min-theme",
    },
  },
}
