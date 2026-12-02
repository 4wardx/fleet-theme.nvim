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

  set("IblIndent", { fg = c.border })
  set("IblScope", { fg = c.accent_strong })
  set("IblWhitespace", { fg = c.fg_subtle })

  return groups
end

return M
