require("config.options")
require("config.pack.indent-blankline")

vim.lsp.enable({ "lua_ls" })

-- diagnostics configuration
vim.diagnostic.config({
  virtual_text = {
    spacing = 1,
    prefix = "●",
    source = "if_many"
  },
  signs = {
    text = {
      [vim.diagnostic.severity.WARN] = "●",
      [vim.diagnostic.severity.INFO] = "●",
      [vim.diagnostic.severity.HINT] = "●",
      [vim.diagnostic.severity.ERROR] = "●"
    }
  },
  underline = true,
  linehl = {
    [vim.diagnostic.severity.WARN] = "DiagnosticWarnLine",
    [vim.diagnostic.severity.INFO] = "DiagnosticInfoLine",
    [vim.diagnostic.severity.HINT] = "DiagnosticHintLine",
    [vim.diagnostic.severity.ERROR] = "DiagnosticErrorLine"
  },
  severity_sort = true,
  float = {
    border = "single",
    source = true
  }
})

-- disabling line number (and relative number),
-- wrap, and tabline for ":checkhealth"
vim.api.nvim_create_autocmd("FileType", {
  pattern = "checkhealth",
  callback = function()
    vim.opt_local.number = false
    vim.opt_local.relativenumber = false
    vim.opt_local.wrap = false
    vim.opt_local.showtabline = 0
  end
})

-- print(vim.inspect(vim.lsp.get_clients({ name = "lua_ls" })[1].server_capabilities))
