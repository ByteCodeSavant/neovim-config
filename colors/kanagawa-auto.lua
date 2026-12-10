if vim.o.background == "light" then
  require("kanagawa-paper").load({ _theme = "canvas" })
else
  require("kanagawa").load("wave")
end
vim.g.colors_name = "kanagawa-auto"
