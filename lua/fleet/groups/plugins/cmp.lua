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

  local kinds = require("fleet.groups.kinds").get(palette)
  set("CmpDocumentation", { fg = c.fg, bg = c.bg_float })
  set("CmpDocumentationBorder", { fg = c.border, bg = c.bg_float })
  set("CmpGhostText", { fg = c.fg_subtle, italic = true })
  set("CmpItemAbbr", { fg = c.fg })
  set("CmpItemAbbrDeprecated", { fg = c.fg_subtle, strikethrough = true })
  set("CmpItemAbbrMatch", { fg = c.accent, bold = true })
  set("CmpItemAbbrMatchFuzzy", { fg = c.accent })
  set("CmpItemKind", { fg = c.fg_muted })
  set("CmpItemMenu", { fg = c.fg_subtle, italic = true })
  for kind, color in pairs(kinds) do
    set("CmpItemKind" .. kind, { fg = color })
  end

  return groups
end

return M
