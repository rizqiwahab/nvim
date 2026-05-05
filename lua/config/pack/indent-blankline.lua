vim.pack.add({
  "https://github.com/lukas-reineke/indent-blankline.nvim"
})

local hooks = require("ibl.hooks")
hooks.register(hooks.type.HIGHLIGHT_SETUP, function()
  vim.api.nvim_set_hl(0, "IndentBlue", { fg = "#a3d5f8" })
end)

require("ibl").setup({
  indent = {
    char = "▏",
    -- tab_char = "▏"
  },
  scope = {
    enabled = true,
    highlight = { "IndentBlue" },
    show_start = true,
    show_end = false,
    show_exact_scope = true,
    include = {
      node_type = {
        lua = { "table_constructor" }
      }
    }
  }
})
