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

  set("TelescopeNormal", { fg = c.fg, bg = c.bg_float })
  set("TelescopeBorder", { fg = c.border, bg = c.bg_float })
  set("TelescopeTitle", { fg = c.accent, bg = c.bg_float, bold = true })
  set("TelescopePromptNormal", { fg = c.fg, bg = c.bg_float })
  set("TelescopePromptBorder", { fg = c.border, bg = c.bg_float })
  set("TelescopePromptTitle", { fg = c.accent_strong, bg = c.bg_float, bold = true })
  set("TelescopePromptPrefix", { fg = c.accent })
  set("TelescopeResultsNormal", { fg = c.fg, bg = c.bg_float })
  set("TelescopeResultsBorder", { fg = c.border, bg = c.bg_float })
  set("TelescopeResultsTitle", { fg = c.accent, bg = c.bg_float })
  set("TelescopePreviewNormal", { fg = c.fg, bg = c.bg_float })
  set("TelescopePreviewBorder", { fg = c.border, bg = c.bg_float })
  set("TelescopePreviewTitle", { fg = c.accent, bg = c.bg_float })
  set("TelescopeSelection", { fg = c.fg, bg = c.bg_visual, bold = true })
  set("TelescopeSelectionCaret", { fg = c.accent, bg = c.bg_visual })
  set("TelescopeMatching", { fg = c.accent, bold = true })
  set("TelescopeMultiSelection", { bg = c.bg_selection })
  set("TelescopeMultiIcon", { fg = c.accent })
  set("TelescopeResultsDiffAdd", { fg = c.added })
  set("TelescopeResultsDiffChange", { fg = c.modified })
  set("TelescopeResultsDiffDelete", { fg = c.deleted })
  set("TelescopeResultsDiffUntracked", { fg = c.hint })
  set("TelescopeResultsClass", { fg = s.type })
  set("TelescopeResultsConstant", { fg = s.constant })
  set("TelescopeResultsField", { fg = s.property })
  set("TelescopeResultsFunction", { fg = s.func })
  set("TelescopeResultsMethod", { fg = s.func })
  set("TelescopeResultsOperator", { fg = s.operator })
  set("TelescopeResultsStruct", { fg = s.type })
  set("TelescopeResultsVariable", { fg = s.variable })
  set("TelescopeResultsNumber", { fg = s.number })
  set("TelescopeResultsString", { fg = s.string })

  return groups
end

return M
