-- ---@param parser_config table<string, ParserInfo>
-- local function add_d2(parser_config)
--   parser_config.d2 = {
--     install_info = {
--       url = "https://github.com/ravsii/tree-sitter-d2",
--       files = { "src/parser.c" },
--       branch = "main",
--     },
--     filetype = "d2",
--     maintainers = {},
--   }
--
--   vim.filetype.add({
--     extension = {
--       d2 = function()
--         return "d2", function(bufnr)
--           vim.bo[bufnr].commentstring = "# %s"
--         end
--       end,
--     },
--   })
-- end

-- Highlight, edit, and navigate code
return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  dependencies = {
    { "nvim-treesitter/nvim-treesitter-textobjects", branch = "main" },
  },
  build = ":TSUpdate",
  lazy = false,
  init = function()
    vim.api.nvim_create_autocmd("User", {
      pattern = "TSUpdate",
      callback = function()
        require("nvim-treesitter.parsers").surrealql = {
          install_info = {
            url = "https://github.com/surrealdb/surrealql-tree-sitter",
            revision = "aa7d25d852754e7e482aa15ffe5ff49fb3106a88",
            branch = "main",
            generate = false,
            generate_from_json = false,
            queries = "queries",
          },
          tier = 1,
        }
      end,
    })
    vim.treesitter.language.register("surrealql", { "surql" })
    vim.filetype.add({
      extension = {
        ["surql"] = "surrealql",
      },
    })
    require("nvim-treesitter").install({
      "c",
      "cpp",
      "go",
      "lua",
      "luadoc",
      "python",
      "html",
      "css",
      "javascript",
      "rust",
      "tsx",
      "typescript",
      "vim",
      "vimdoc",
      "ledger",
      "markdown",
      "markdown_inline",
      "kdl",
      "yaml",
      "astro",
      "json",
      "nix",
      "regex",
      "surrealql",
    })
  end,
}
