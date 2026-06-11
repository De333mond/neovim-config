if false then return end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE

-- This will run last in the setup process.
-- This is just pure lua so anything that doesn't
-- fit in the normal config locations above can go here


vim.api.nvim_create_autocmd({ "FocusLost", "BufLeave" }, {
  desc = "Автоматическое сохранение всех измененных буферов при потере фокуса",
  pattern = "*",
  callback = function()
    -- Проверяем, что буфер можно сохранить, он изменен и это обычный файл
    if vim.bo.modified and vim.bo.buftype == "" and vim.fn.expand("%") ~= "" then
      vim.api.nvim_command("silent! wa")
    end
  end,
})

