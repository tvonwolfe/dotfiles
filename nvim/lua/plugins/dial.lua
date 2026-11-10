return {
  'monaqa/dial.nvim',
  config = function()
    local augend = require('dial.augend')
    local augends = require('dial.config').augends

    local defaults = {
      augend.integer.alias.decimal,
      augend.integer.alias.decimal_int,
      augend.integer.alias.hex,
      augend.integer.alias.binary,
      augend.semver.alias.semver,
      augend.date.alias["%Y/%m/%d"],
      augend.date.alias["%Y-%m-%d"],
      augend.constant.alias.bool,
      augend.constant.alias.en_weekday_full,
      augend.constant.new({
        elements = { "&&", "||" },
        word = false,
        cyclic = true,
      }),
    }

    augends:register_group({
      default = defaults
    })

    augends:on_filetype({
      typescript = vim.tbl_extend('force', defaults, {
        augend.constant.new { elements = { "let", "const" } },
      }),
      cs = vim.tbl_extend('force', defaults, {
        augend.constant.new { elements = { "public", "private" } }
      })
    })
  end,
  keys = {
    { '<C-a>', function() require('dial.map').manipulate('increment', 'normal') end },
    { '<C-x>', function() require('dial.map').manipulate('decrement', 'normal') end }
  },
}
