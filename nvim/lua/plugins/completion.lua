return {
  {
    "saghen/blink.cmp",
    opts = function(_, opts)
      -- Use Tab to accept completion; never accept with Enter
      opts.keymap = {
        preset = "super-tab",
        ["<CR>"] = { "fallback" },
      }

      -- Add Dataform completion source for .sqlx files
      opts.sources = opts.sources or {}
      opts.sources.providers = opts.sources.providers or {}
      opts.sources.providers.dataform = {
        name = "Dataform",
        module = "dataform.completion.blink",
      }
      opts.sources.per_filetype = opts.sources.per_filetype or {}
      opts.sources.per_filetype.sqlx = { "dataform", "lsp", "path", "snippets", "buffer" }

      return opts
    end,
  },
}
