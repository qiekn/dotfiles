-- Use Conform for the native gq formatting operator.
vim.bo.formatexpr = "v:lua.require'conform'.formatexpr()"

-- Make = format Jai code instead of just reindenting it.
vim.keymap.set("n", "=",  "gq",  { buffer = true })
vim.keymap.set("n", "==", "gqq", { buffer = true })
vim.keymap.set("x", "=",  "gq",  { buffer = true })
