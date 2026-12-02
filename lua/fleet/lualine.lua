local M = {}

---@param variant string
---@return table
function M.theme(variant)
  local palette = require("fleet.palettes")[variant]
  local c = palette.colors
  local s = palette.syntax

  local function mode(color)
    return { bg = color, fg = c.bg, gui = "bold" }
  end

  return {
    normal = {
      a = mode(c.accent),
      b = { bg = c.bg_alt, fg = c.fg },
      c = { bg = c.bg, fg = c.fg_muted },
    },
    insert = { a = mode(c.success) },
    visual = { a = mode(s.constant) },
    replace = { a = mode(c.error) },
    command = { a = mode(s.number) },
    terminal = { a = mode(s.type) },
    inactive = {
      a = { bg = c.bg_alt, fg = c.fg_muted },
      b = { bg = c.bg_alt, fg = c.fg_muted },
      c = { bg = c.bg, fg = c.fg_subtle },
    },
  }
end

return M
