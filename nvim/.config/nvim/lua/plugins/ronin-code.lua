return {
  {
    "AlexanderTemp/ronin-code.nvim",
    dir = "~/Projects/ronin-code.nvim",
    opts = { dir = "~/Projects/algorithms-training" },
    cmd = "Ronin",
    keys = {
      {
        "<leader>oo",
        function()
          require("ronin").home()
        end,
        desc = "Ronin home",
      },
      {
        "<leader>on",
        function()
          require("ronin").new()
        end,
        desc = "New problem",
      },
      {
        "<leader>or",
        function()
          require("ronin").run()
        end,
        desc = "Run test cases",
      },
      {
        "<leader>og",
        function()
          require("ronin").guide()
        end,
        desc = "Toggle syntax guide",
      },
    },
  },
}
