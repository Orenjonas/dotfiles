return {
  {
    "magal1337/dataform.nvim",
    ft = { "sqlx" },
    cmd = {
      "DataformCompileFull",
      "DataformCompileIncremental",
      "DataformGoToRef",
      "DataformRunAction",
      "DataformRunActionIncremental",
      "DataformRunAssertions",
      "DataformRunTag",
      "DataformRunAll",
      "DataformFindDependencies",
      "DataformFindDependents",
      "DataformClearCache",
    },
    init = function()
      vim.filetype.add({
        extension = {
          sqlx = "sqlx",
        },
      })
    end,
    opts = {
      compile_on_save = true,
      cache = true,
      cache_persist = false,
    },
    keys = {
      { "<leader>dc", "<cmd>DataformCompileFull<cr>", desc = "Compile Full (BQ dry-run)" },
      { "<leader>di", "<cmd>DataformCompileIncremental<cr>", desc = "Compile Incremental" },
      { "<leader>dg", "<cmd>DataformGoToRef<cr>", desc = "Go to ${ref()}" },
      { "<leader>dr", "<cmd>DataformRunAction<cr>", desc = "Run Current Model" },
      { "<leader>dI", "<cmd>DataformRunActionIncremental<cr>", desc = "Run Model Incremental" },
      { "<leader>da", "<cmd>DataformRunAssertions<cr>", desc = "Run Assertions" },
      { "<leader>dt", ":DataformRunTag ", desc = "Run Tag" },
      { "<leader>dA", "<cmd>DataformRunAll<cr>", desc = "Run Entire Project" },
      { "<leader>dd", "<cmd>DataformFindDependencies<cr>", desc = "Find Dependencies" },
      { "<leader>dD", "<cmd>DataformFindDependents<cr>", desc = "Find Dependents" },
      { "<leader>dx", "<cmd>DataformClearCache<cr>", desc = "Clear Cache" },
    },
  },
  {
    "folke/which-key.nvim",
    opts = {
      spec = {
        { "<leader>d", group = "dataform" },
      },
    },
  },
}
