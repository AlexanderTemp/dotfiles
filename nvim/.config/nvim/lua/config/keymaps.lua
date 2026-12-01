local chicote = require("custom.custom")
chicote.cowboy()

local keymap = vim.keymap
local opts = { noremap = true, silent = true }

keymap.set("n", "<leader>wj", ":split<Return>", opts)
keymap.set("n", "<leader>wl", ":vsplit<Return>", opts)

keymap.set("n", "<C-h>", "<C-w>h", opts)
keymap.set("n", "<C-k>", "<C-w>k", opts)
keymap.set("n", "<C-j>", "<C-w>j", opts)
keymap.set("n", "<C-l>", "<C-w>l", opts)

keymap.set("n", "<leader>wc", "<cmd>close<CR>", opts)

keymap.set("n", "<C-d>", "<C-d>zz")
keymap.set("n", "<C-u>", "<C-u>zz")
keymap.set("n", "<C-f>", "<C-f>zz")
keymap.set("n", "<C-b>", "<C-b>zz")

keymap.set("n", "<leader>q", function()
  require("snacks").bufdelete()
end, { desc = "Close buffer" })

pcall(keymap.del, "n", "<leader>qq")
keymap.set("n", "<leader>Qq", "<cmd>qa<cr>", { desc = "Quit All" })

local function path_with_lines(absolute)
  local file = vim.api.nvim_buf_get_name(0)
  if file == "" then
    vim.notify("Buffer has no file name", vim.log.levels.WARN)
    return nil
  end
  file = vim.uv.fs_realpath(file) or file
  local path = file
  if not absolute then
    local root = vim.fs.root(file, ".git") or vim.uv.cwd()
    path = vim.fs.relpath(root, file) or file
  end
  local first, last = vim.fn.line("v"), vim.fn.line(".")
  if first > last then
    first, last = last, first
  end
  local lines = first == last and ("#L" .. first) or ("#L" .. first .. "-" .. last)
  return path .. lines, first, last
end

local function copy(text)
  vim.fn.setreg("+", text)
  if vim.fn.mode():match("[vV\22]") then
    vim.cmd("normal! \27")
  end
  vim.notify("Copied: " .. vim.split(text, "\n")[1])
end

keymap.set({ "n", "x" }, "<leader>yf", function()
  local ref = path_with_lines(false)
  if ref then
    copy(ref)
  end
end, { desc = "Copy relative path with lines" })

keymap.set({ "n", "x" }, "<leader>yp", function()
  local ref = path_with_lines(true)
  if ref then
    copy(ref)
  end
end, { desc = "Copy absolute path with lines" })

keymap.set("x", "<leader>yc", function()
  local ref, first, last = path_with_lines(false)
  if not ref then
    return
  end
  local code = vim.api.nvim_buf_get_lines(0, first - 1, last, false)
  copy(ref .. "\n```" .. vim.bo.filetype .. "\n" .. table.concat(code, "\n") .. "\n```")
end, { desc = "Copy selection as code block" })

keymap.set("n", "<leader>gB", function()
  require("gitsigns").blame()
end, { desc = "Blame buffer" })

keymap.set("n", "<leader>go", function()
  local file = vim.api.nvim_buf_get_name(0)
  if file == "" then
    vim.notify("Buffer has no file name", vim.log.levels.WARN)
    return
  end
  file = vim.uv.fs_realpath(file) or file
  local line = vim.fn.line(".")
  local result = vim
    .system({ "git", "blame", "--porcelain", "--contents", "-", "-L", line .. "," .. line, "--", file }, {
      cwd = vim.fs.dirname(file),
      stdin = vim.api.nvim_buf_get_lines(0, 0, -1, false),
      text = true,
    })
    :wait()
  if result.code ~= 0 then
    vim.notify(vim.trim(result.stderr), vim.log.levels.ERROR)
    return
  end
  local sha, orig_line = result.stdout:match("^(%x+) (%d+)")
  if not sha or sha:match("^0+$") then
    vim.notify("Line not committed yet", vim.log.levels.WARN)
    return
  end
  local orig_path = result.stdout:match("\nfilename ([^\n]+)")
  require("gitsigns").show(sha .. ":" .. orig_path, { open = "tabedit" }, function()
    pcall(vim.api.nvim_win_set_cursor, 0, { tonumber(orig_line), 0 })
  end)
end, { desc = "Open file at blamed commit" })

local project_files = { "package.json", "build.gradle.kts", "build.gradle", "pom.xml", "Cargo.toml" }

keymap.set("n", "<leader>fP", function()
  local start = vim.api.nvim_buf_get_name(0)
  if start == "" then
    start = vim.uv.cwd()
  end
  local found = vim.fs.find(project_files, { path = vim.fs.dirname(start), upward = true })[1]
  if not found then
    vim.notify("No project file found", vim.log.levels.WARN)
    return
  end
  local width = math.floor(vim.o.columns * 0.8)
  local height = math.floor(vim.o.lines * 0.8)
  local buf = vim.fn.bufadd(found)
  vim.fn.bufload(buf)
  local win = vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    width = width,
    height = height,
    col = math.floor((vim.o.columns - width) / 2),
    row = math.floor((vim.o.lines - height) / 2),
    border = "rounded",
    title = " " .. vim.fs.basename(found) .. " ",
    title_pos = "center",
  })
  local close_keys = { "q", "<Esc>" }
  for _, lhs in ipairs(close_keys) do
    keymap.set("n", lhs, function()
      vim.api.nvim_win_close(win, true)
    end, { buffer = buf, nowait = true })
  end
  vim.api.nvim_create_autocmd("WinClosed", {
    pattern = tostring(win),
    once = true,
    callback = function()
      for _, lhs in ipairs(close_keys) do
        pcall(keymap.del, "n", lhs, { buffer = buf })
      end
    end,
  })
end, { desc = "Open project file (package.json, build.gradle, pom.xml, Cargo.toml)" })

keymap.set("n", "x", '"_x', { desc = "Delete char without yanking" })
keymap.set({ "n", "x" }, "<leader>p", '"0p', { desc = "Paste last yank" })
keymap.set({ "n", "x" }, "<leader>P", '"0P', { desc = "Paste last yank before" })
