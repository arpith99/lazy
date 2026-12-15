return {
  {
    "rcarriga/nvim-dap-ui",
    opts = {
      -- Stacks: <CR> jumps to the frame (default is only "o")
      element_mappings = { stacks = { open = { "<CR>", "o" }, expand = "<2-LeftMouse>" } },
    },
    init = function()
      -- nvim-dap starts the Console terminal at half the screen height. When the
      -- Console window shrinks it, Neovim only keeps the view on the output if the
      -- window's cursor is on the last line, so keep it there.
      vim.api.nvim_create_autocmd("TermOpen", {
        callback = function(ev)
          if vim.bo[ev.buf].filetype ~= "dapui_console" or vim.b[ev.buf].console_follow then
            return
          end
          vim.b[ev.buf].console_follow = true
          vim.api.nvim_buf_attach(ev.buf, false, {
            on_lines = function(_, buf)
              vim.schedule(function()
                for _, win in ipairs(vim.fn.win_findbuf(buf)) do
                  if win ~= vim.api.nvim_get_current_win() then
                    vim.api.nvim_win_call(win, function()
                      vim.cmd("normal! G")
                    end)
                  end
                end
              end)
            end,
          })
        end,
      })
    end,
  },
}
