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

  set("TreesitterContext", { bg = c.bg_alt })
  set("TreesitterContextLineNumber", { fg = c.fg_linenr, bg = c.bg_alt })
  set("TreesitterContextBottom", { fg = c.border })
  set("TreesitterContextSeparator", { fg = c.border })

  return groups
end

return M
