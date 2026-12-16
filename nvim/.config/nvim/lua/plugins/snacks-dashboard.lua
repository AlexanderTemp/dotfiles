local pixels = {
  "                                       ",
  "                  kkkkkkk              ",
  "               kkkyyyyyyykkk           ",
  "           kkkkyyyyyyyyyyyyykkkk       ",
  "         kkyyyyyyyyyyyyyyyyyyyyykk     ",
  "       kkyyyyyyyyyyyyyyyyyyyyyyyyykk   ",
  "      kyyyyykyyyyyyyyyyyyyyyyykyyyyyk  ",
  "     kkyyyyykyyykkyyyyyyykkyyykyyyyykk ",
  "    kkkkyykkyykkyyyyykyyyyykkyykkyykkkk",
  "   kkkkkkk kyyyyyyyyyyyyyyyyyyyk kkkkkk",
  "           kyyyyyyyykkkyyyyyyyyk       ",
  "          kyyrryyyykkkkkyyyyrryyk      ",
  "kkkkkk    kyrrrryyykrrrkyyyrrrryk      ",
  "kyyyyykkk kyrrrryyykrrrkyyyrrrryk      ",
  "kyyyyyyyykkyyrryyyykrrrkkkyyrryyk      ",
  "kyyyyyyyyykyyyyyyyyykkkkyykyyyyyk      ",
  "kyyyyyyyyyykyyyyyyyyyyykyyykyyyk       ",
  "kyyyyyyyyyykyyyyyyyyyyyykyyykyyk       ",
  "kkkkyyyyyyykkyyyyyyyyyyyykyyykkk       ",
  "    kkkyyyykyyyyyyyyyyyyykyyykyk       ",
  "       kkyykyyyykyyyyyyyyykyyyyk       ",
  "     kkyyykkyyyykyyyyyyyyykyyyyk       ",
  "   kkyyykkkyyyyykyyyyyyyyyyyyyyyk      ",
  "  kyyykkkkkyykyyykyyyyyyyyyyyyyyk      ",
  "   kkyyykkkyykyyykyyyyyyyyyyyyyyk      ",
  "     kkyyykyyykyykyyyyyyyyyyyyyyk      ",
}
local colors = { k = "#4a4a4a", y = "#ffcc33", r = "#ff5a4d" }

local function pikachu()
  local text = {}
  for row = 1, #pixels, 2 do
    for col = 1, #pixels[row] do
      local top, bottom = pixels[row]:sub(col, col), pixels[row + 1]:sub(col, col)
      local fg, bg, char = colors[top], colors[bottom], "▀"
      if not fg then
        fg, bg, char = bg, nil, bg and "▄" or " "
      end
      local hl = ("Pikachu_%s_%s"):format((fg or "none"):gsub("#", ""), (bg or "none"):gsub("#", ""))
      vim.api.nvim_set_hl(0, hl, { fg = fg, bg = bg })
      text[#text + 1] = { char, hl = hl }
    end
    text[#text + 1] = { "\n" }
  end
  return { text = text, align = "center", padding = 1 }
end

os.setlocale("C", "time")
local timer = assert(vim.uv.new_timer())

local function clock()
  timer:start(
    (60 - os.date("*t").sec) * 1000,
    0,
    vim.schedule_wrap(function()
      Snacks.dashboard.update()
    end)
  )
  return {
    align = "center",
    padding = 2,
    text = {
      { "󰃭 ", hl = "SnacksDashboardIcon" },
      { os.date("%A, %d %B"), hl = "SnacksDashboardDesc" },
      { "    󰥔 ", hl = "SnacksDashboardIcon" },
      { os.date("%H:%M"), hl = "SnacksDashboardKey" },
    },
  }
end

local quotes = {
  { "Above all, don't lie to yourself.", "Dostoevsky, The Brothers Karamazov" },
  {
    "The secret of man's being is not only to live\nbut to have something to live for.",
    "Dostoevsky, The Brothers Karamazov",
  },
  { "Taking a new step, uttering a new word\nis what they fear most.", "Dostoevsky, Crime and Punishment" },
  { "One must still have chaos in one,\nto give birth to a dancing star.", "Nietzsche, Thus Spake Zarathustra" },
  { "There is nothing stronger than those two:\npatience and time, they will do it all.", "Tolstoy, War and Peace" },
  { "All human wisdom is summed up in these two words:\nWait and hope.", "Dumas, The Count of Monte Cristo" },
  { "It is nothing to die; it is dreadful not to live.", "Hugo, Les Misérables" },
  { "To dare; that is the price of progress.", "Hugo, Les Misérables" },
  {
    "Our doubts are traitors, and make us lose the good\nwe oft might win by fearing to attempt.",
    "Shakespeare, Measure for Measure",
  },
  { "There is nothing either good or bad\nbut thinking makes it so.", "Shakespeare, Hamlet" },
  { "Diligence is the mother of good fortune.", "Cervantes, Don Quixote" },
  { "I am no bird; and no net ensnares me.", "Charlotte Brontë, Jane Eyre" },
  { "I'm not afraid of storms,\nfor I'm learning how to sail my ship.", "Louisa May Alcott, Little Women" },
  { "I know not all that may be coming,\nbut be it what it will, I'll go to it laughing.", "Melville, Moby Dick" },
  {
    "You have seen how a man was made a slave;\nyou shall see how a slave was made a man.",
    "Frederick Douglass, Narrative of the Life",
  },
  {
    "Not I, not any one else can travel that road for you,\nyou must travel it for yourself.",
    "Whitman, Leaves of Grass",
  },
  { "I am large, I contain multitudes.", "Whitman, Leaves of Grass" },
  { "Take nothing on its looks; take everything on evidence.", "Dickens, Great Expectations" },
  {
    "Isn't it nice to think that tomorrow is a new day\nwith no mistakes in it yet?",
    "L. M. Montgomery, Anne of Green Gables",
  },
  { "The little things are infinitely the most important.", "Conan Doyle, The Adventures of Sherlock Holmes" },
  { "Nothing contributes so much to tranquillise the mind\nas a steady purpose.", "Mary Shelley, Frankenstein" },
  { "My courage always rises\nwith every attempt to intimidate me.", "Jane Austen, Pride and Prejudice" },
  {
    "If you have built castles in the air, your work need\nnot be lost; that is where they should be.\nNow put the foundations under them.",
    "Thoreau, Walden",
  },
  { "Only that day dawns to which we are awake.", "Thoreau, Walden" },
  { "Nothing great was ever achieved without enthusiasm.", "Emerson, Circles" },
  { "Trust thyself: every heart vibrates to that iron string.", "Emerson, Self-Reliance" },
}
local quote = quotes[vim.uv.hrtime() % #quotes + 1]

return {
  {
    "folke/snacks.nvim",
    opts = {
      explorer = {
        enabled = true,
        open = false,
      },
      dashboard = {
        sections = {
          pikachu,
          clock,
          { section = "keys", padding = 1 },
          {
            align = "center",
            padding = 1,
            text = {
              { quote[1] .. "\n", hl = "SnacksDashboardDesc" },
              { "— " .. quote[2], hl = "SnacksDashboardFooter" },
            },
          },
          { section = "startup" },
        },
        preset = {
          keys = {
            { icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
            { icon = " ", key = "x", desc = "Lazy Extras", action = ":LazyExtras" },
            { icon = "󰒲 ", key = "l", desc = "Lazy", action = ":Lazy" },
            { icon = " ", key = "q", desc = "Quit", action = ":qa" },
          },
        },
      },
    },
  },
}
