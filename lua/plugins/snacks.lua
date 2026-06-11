return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      -- Настройки исключений для поиска
      exclude = {
        "node_modules",
        ".git",
        "venv",
        ".venv",
        "build",
        "dist",
        "package-lock.json",
      },
    },
  },
}
