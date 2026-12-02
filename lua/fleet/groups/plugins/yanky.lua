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

  set("YankyPut", { fg = c.fg, bg = c.bg_selection })
  set("YankyYanked", { fg = c.accent, bold = true })

  return groups
end

return M
