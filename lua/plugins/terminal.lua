-- <C-/> terminal runs fish; vim.o.shell stays bash for :!, :make and plugins
return {
  {
    "folke/snacks.nvim",
    opts = {
      terminal = { shell = "fish" },
    },
  },
}
