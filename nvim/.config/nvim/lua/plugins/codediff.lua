return {
  {
    "esmuellert/codediff.nvim",
    cmd = "CodeDiff",
    keys = {
      { "<leader>gvo", "<cmd>CodeDiff<cr>", desc = "CodeDiff Open" },
      { "<leader>gvh", "<cmd>CodeDiff history %<cr>", desc = "CodeDiff File History" },
      { "<leader>gvH", "<cmd>CodeDiff history<cr>", desc = "CodeDiff Repo History" },
    },
    opts = {
      explorer = {
        width = 50,
        view_mode = "tree",
        auto_open_on_cursor = true,
        line_stats = { enabled = true },
      },
      diff = {
        compact = true,
        compact_context_lines = 8,
      },
      keymaps = {
        conflict = {
          accept_current = "dho",
          accept_incoming = "dht",
          accept_both = "dha",
          discard = "dhb",
          accept_all_current = "dhO",
          accept_all_incoming = "dhT",
          accept_all_both = "dhA",
          discard_all = "dhB",
        },
      },
    },
  },
}
