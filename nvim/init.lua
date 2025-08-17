-- Загружаем модули
require("options")
require("plugins")
require("lsp")


vim.api.nvim_create_user_command("ReloadConfig", function()
  local ignore = {
    "lazy",               -- сам lazy.nvim
    "lazy.core",          -- внутренности
    "lazy.core.config",
    "lazy.core.loader",
    "lazy.core.util",
  }

  for name,_ in pairs(package.loaded) do
    if (
      (name:match("^options") or name:match("^lsp") or name:match("^plugins")) and
      not vim.tbl_contains(ignore, name)
    ) then
      package.loaded[name] = nil
    end
  end

  -- Перезагрузка настроек (без lazy.setup)
  require("options")
  require("plugins") -- здесь без повторного вызова lazy.setup()
  require("lsp")

  vim.notify("🔁 Конфигурация частично перезагружена (без lazy.setup)", vim.log.levels.INFO)
end, {})

