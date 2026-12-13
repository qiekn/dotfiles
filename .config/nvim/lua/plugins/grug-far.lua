return {
  'MagicDuck/grug-far.nvim',
  -- Note (lazy loading): grug-far.lua defers all it's requires so it's lazy by default
  -- additional lazy config to defer loading is not really needed...
  opts = {
    -- prefills = {
    --   paths = "C:/msys64/opt/jai/modules",
    -- },
    prefills = {
      paths = "\n", -- Fix ultisnip.
    },
    engines = {
      ripgrep = {
        placeholders = {
          search      = "e.g. foo  foo([a-z0-9]*)",
          replacement = "e.g. bar  ${1}_foo",
          filesFilter = "e.g. *.{jai,bla}  **/docs/*.md  (specify one per line)",
          flags       = "e.g. -i -s -S -w"
        },
      },
    },
  },
}
