return {
  {
    "coder/claudecode.nvim",
    keys = {
      { "<C-.>", "<cmd>ClaudeCode<cr>", mode = { "n", "t" }, desc = "Toggle Claude" },
    },
    opts = {
      terminal = {
        split_width_percentage = 0.25,
        snacks_win_opts = {
          wo = {
            winhighlight = "Normal:Normal,NormalNC:NormalNC,WinBar:WinBar,WinBarNC:WinBarNC,WinSeparator:WinSeparator",
          },
        },
      },
    },
  },
}
