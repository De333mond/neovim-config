-- Установка прокси для Mason и его внутренних инструментов (укажите ваш порт вместо 7890)
vim.env.http_proxy = "http://127.0.0.1:2080"
vim.env.https_proxy = "http://127.0.0.1:2080"
vim.env.all_proxy = "socks5://127.0.0.1:2080" -- Удалите или закомментируйте эту строку, если не используете SOCKS5

-- Настройка Mason

---@type LazySpec
return {
  -- Использование mason-tool-installer для автоматической установки пакетов Mason
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    -- Переопределение `require("mason-tool-installer").setup(...)`
    opts = {
      -- Обязательно используйте имена, которые отображаются в `:Mason`
      ensure_installed = {

        -- Python
        "pyright", 
        "ruff",
        "debugpy",

        -- Lua
        -- Установка языковых серверов (LSP)
        "lua-language-server",

        -- Установка форматировщиков (Formatters)
        "stylua",

        -- Установка отладчиков (Debuggers)
        "debugpy",

        -- Установка других пакетов
        "tree-sitter-cli",
      },
    },
  },
}

