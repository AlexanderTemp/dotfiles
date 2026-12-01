return {
  {
    "b0o/incline.nvim",
    event = "VeryLazy",
    opts = {
      window = {
        margin = { vertical = 0, horizontal = 1 },
        zindex = 10,
      },
      hide = {
        cursorline = "smart",
      },
      render = function(props)
        local filename = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(props.buf), ":t")
        if filename == "" then
          filename = "[No Name]"
        end
        if vim.bo[props.buf].modified then
          filename = "[+] " .. filename
        end
        local icon, hl = MiniIcons.get("file", filename)
        return { { icon, group = hl }, { " " }, { filename } }
      end,
    },
  },
}
