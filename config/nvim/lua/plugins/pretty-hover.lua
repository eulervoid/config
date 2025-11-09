return {
  "Fildo7525/pretty_hover",
  event = "LspAttach",
  opts = {
    max_width = 120,
    multi_server = true,
  },
  keys = {
    {
      "K",
      function()
        require("pretty_hover").hover()
      end,
      desc = "Hover",
      mode = "n",
    },
  },
}
