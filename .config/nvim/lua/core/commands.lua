local cmd = vim.cmd
local command = vim.api.nvim_create_user_command
local autocmd = vim.api.nvim_create_autocmd

cmd("command Q q!")
cmd("command Symbols Neotree document_symbols")
cmd("command Rmd RenderMarkdown toggle")
cmd("command Terminal vsplit | terminal")

-- cmd([[command CollapseEmpty execute "normal! GoZ\<Esc>:g/^$/.,/./-j\<CR>Gdd:noh\<CR>"]])
cmd([[command CollapseBlank execute "normal! GoZ\<Esc>:g/^[ \<Tab>]*$/.,/[^ \<Tab>]/-j\<CR>Gdd:noh\<CR>"]])

-- When you open neovim, change current windows terminal background
local function sync_terminal_bg()
  local normal = vim.api.nvim_get_hl(0, { name = "Normal" })

  if not normal.bg then
    return
  end

  local bg = string.format("#%06x", normal.bg)

  io.write(string.format("\27]11;%s\7", bg))
end

autocmd("ColorScheme", {
  callback = sync_terminal_bg,
})

autocmd("VimEnter", {
  callback = sync_terminal_bg,
})

-- When exit vim, reset windows terminal background color
local original_bg = "#282c34"

autocmd("VimLeavePre", {
  callback = function()
    io.write(string.format("\27]11;%s\7", original_bg))
  end,
})

-- Search jai standard modules
command("Jai", function(opts)
  local jai_modules = "/opt/jai/modules"
  local pattern = opts.args

  if pattern == "" then
    print("Usage: :Jai <pattern>")
    return
  end

  cmd("silent grep! " .. vim.fn.shellescape(pattern) .. " " .. jai_modules)
  cmd("copen")
end, {
  nargs = "+",
})

command("Grep", function(opts)
    cmd("silent grep! " .. opts.args)
    cmd("copen")
    cmd("redraw!")
end, {
    nargs = "+",
    complete = "file",
})

command("JaiModules", function()
  require("grug-far").open({
    prefills = {
      paths = "C:/msys64/opt/jai/modules",
    },
  })
end, {
    desc = "Search Jai modules",
  })

-- Toggle nvim-cmp autocomplete
command("CmpToggle", function()
  local cmp = require("cmp")

  local enabled = cmp.get_config().completion.autocomplete ~= false

  local autocomplete = false
  if not enabled then
    autocomplete = { cmp.TriggerEvent.TextChanged } or false
  end

  cmp.setup({
    completion = {
      autocomplete = autocomplete,
    },
  })

  if enabled then
    cmp.close()
  end

  vim.notify("Cmp autocomplete: " .. (enabled and "OFF" or "ON"))
end, {})

-- Quick change comment color
command("Comment", function(opts)
  vim.api.nvim_set_hl(0, "Comment", {
    fg = opts.args,
  })
end, {
    nargs = 1,

    complete = function()
      return {
        "#40c040",
        "#8b949e",
        "#ff0000",
      }
    end,
  })

-- Toggle conceal
command("Conceal", function(opts)
  local value = opts.args

  if value == "on" then
    vim.wo.conceallevel = 2
  elseif value == "off" then
    vim.wo.conceallevel = 0
  else
    vim.wo.conceallevel = vim.wo.conceallevel == 0 and 2 or 0
  end
end, { nargs = "?" })
