return {
  {
    "nvim-mini/mini.diff",
    event = "LazyFile",
    keys = {
      {
        "<leader>gd",
        function()
          local MiniDiff = require("mini.diff")
          if not MiniDiff.get_buf_data(0) then
            vim.notify("No git diff for this buffer", vim.log.levels.WARN)
            return
          end
          MiniDiff.toggle_overlay(0)
        end,
        desc = "Toggle diff overlay",
      },
    },
    opts = {
      view = {
        overlay_style = "hunk",
        priority = 1,
      },
      mappings = {
        apply = "",
        reset = "",
        textobject = "",
        goto_first = "",
        goto_prev = "",
        goto_next = "",
        goto_last = "",
      },
    },
  },
}
