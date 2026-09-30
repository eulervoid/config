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

local function add_surrealql()
  vim.api.nvim_create_autocmd("User", {
    pattern = "TSUpdate",
    callback = function()
      require("nvim-treesitter.parsers").surrealql = {
        install_info = {
          url = "https://github.com/surrealdb/surrealql-tree-sitter",
          revision = "329dcec0a057e4bc25d71e2c97e16c391573ecb0",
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
end

local function add_lini()
  vim.api.nvim_create_autocmd("User", {
    pattern = "TSUpdate",
    callback = function()
      require("nvim-treesitter.parsers").lini = {
        install_info = {
          url = "https://github.com/monfa-red/lini",
          revision = "627eacc481b1c9918c2686181968f6e90cd0b6bc",
          branch = "main",
          location = "editors/zed/tree-sitter-lini",
          queries = "editors/zed/languages/lini",
          generate = false,
        },
        tier = 1,
      }
    end,
  })
  vim.treesitter.language.register("lini", { "lini" })
  vim.filetype.add({
    extension = {
      lini = "lini",
    },
  })
end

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
    add_surrealql()
    add_lini()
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
      "lini",
    })
  end,
}
