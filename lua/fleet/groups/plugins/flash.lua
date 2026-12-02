local M = {}

---@param palette table
function M.get(palette)
  local c = palette.colors

  local groups = {}

  local function set(name, spec)
    groups[name] = spec
  end

  local function link(name, target)
    groups[name] = { link = target }
  end

  set("FlashBackdrop", { fg = c.fg_subtle })
  set("FlashMatch", { fg = c.fg, bg = c.bg_search })
  set("FlashCurrent", { fg = c.bg, bg = c.accent_strong, bold = true })
  set("FlashLabel", { fg = c.bg, bg = c.error, bold = true })

  return groups
end

return M
