local M = {}

---@param palette table
function M.get(palette)
  local c = palette.colors
  local s = palette.syntax

  local groups = {}

  local function set(name, spec)
    groups[name] = spec
  end

  local function link(name, target)
    groups[name] = { link = target }
  end

  set("WhichKey", { fg = s.func })
  set("WhichKeyGroup", { fg = c.accent })
  set("WhichKeyDesc", { fg = c.fg })
  set("WhichKeySeparator", { fg = c.fg_subtle })
  set("WhichKeyFloat", { bg = c.bg_float })
  set("WhichKeyBorder", { fg = c.border, bg = c.bg_float })
  set("WhichKeyValue", { fg = c.fg_muted })
  set("WhichKeyNormal", { fg = c.fg, bg = c.bg_float })
  set("WhichKeyTitle", { fg = c.accent, bg = c.bg_float, bold = true })
  set("WhichKeyIcon", { fg = c.accent })

  return groups
end

return M
