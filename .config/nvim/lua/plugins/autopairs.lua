-- autopairs
-- https://github.com/windwp/nvim-autopairs

return {
  "windwp/nvim-autopairs",
  event = "InsertEnter",
  cmd = "Autopairs",
  dependencies = { "hrsh7th/nvim-cmp" }, -- Optional dependency
  config = function()
    local autopairs = require("nvim-autopairs")

    local enabled_by_default = true

    autopairs.setup({})

    if not enabled_by_default then
      autopairs.disable()
    end

    -- Configure
    local Rule = require('nvim-autopairs.rule')
    local npairs = require('nvim-autopairs')

    for _, rule in ipairs(npairs.get_rules("`")) do
      rule.not_filetypes = rule.not_filetypes or {}
      table.insert(rule.not_filetypes, "jai")
    end

    -- npairs.add_rules({
    --   Rule("%", "%", "-jai"),
    -- })

    -- Automatically add () after selecting a procedure.
    local cmp_autopairs = require('nvim-autopairs.completion.cmp')
    local cmp = require('cmp')
    cmp.event:on(
      'confirm_done',
      cmp_autopairs.on_confirm_done()
    )

    -- Toggle on/off
    vim.api.nvim_create_user_command("Autopairs", function(opts)
      if opts.args == "on"      then autopairs.enable()
      elseif opts.args == "off" then autopairs.disable()
      elseif opts.args == ""    then autopairs.toggle()
      else
        vim.notify("Usage: Autopairs [on|off]", vim.log.levels.ERROR)
        return
      end

      print("Autopairs: " .. (autopairs.state.disabled and "off" or "on"))
    end, {
        nargs = "?",
        complete = function()
          return { "on", "off" }
        end,
      })
  end,
}
