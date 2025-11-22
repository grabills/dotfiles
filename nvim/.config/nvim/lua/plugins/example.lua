return {
  "github/copilot.vim",
  -- Set lazy to false if you want copilot to start automatically
  -- Otherwise, it will only start when you run a command like :Copilot
  lazy = false,
  config = function()
    -- These settings are recommended to prevent conflicts with other plugins
    -- They disable the default keymappings for accepting suggestions,
    -- allowing you to set your own.
    vim.g.copilot_no_tab_map = true
    vim.g.copilot_no_default_keymaps = true
  end,
}
