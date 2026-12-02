local M = {}

--- Apply a generated palette to Neovim.
---@param palette table
---@param config Fleet.Config
---@param variant string
function M.apply(palette, config, variant)
  local groups = require("fleet.groups").setup(palette, config)
  require("fleet.util").apply(groups)

  if config.terminal_colors then
    for index, color in ipairs(palette.terminal) do
      vim.g["terminal_color_" .. (index - 1)] = color
    end
  else
    for index = 0, 15 do
      vim.g["terminal_color_" .. index] = nil
    end
  end

  vim.g.colors_name = "fleet-" .. variant
end

return M
