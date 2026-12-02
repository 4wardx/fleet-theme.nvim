local M = {}

function M.check()
  local health = vim.health or require("health")

  health.start("fleet-theme.nvim")

  local fleet = require("fleet")
  local palettes = require("fleet.palettes")

  local variants = vim.tbl_keys(palettes)
  table.sort(variants)
  health.info("variants: " .. table.concat(variants, ", "))

  if vim.o.termguicolors then
    health.ok("'termguicolors' is enabled")
  else
    health.warn("'termguicolors' is disabled; Fleet colours will not render correctly")
  end

  if fleet.variant then
    health.ok("active variant: " .. fleet.variant)
  else
    health.warn("Fleet is not loaded; run `:colorscheme fleet`")
  end

  local enabled = require("fleet.groups").enabled(require("fleet.config").options)
  health.info("plugin integrations: " .. (#enabled > 0 and table.concat(enabled, ", ") or "none"))
end

return M
