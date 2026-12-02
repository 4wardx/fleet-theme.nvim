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

  set("LspReferenceText", { bg = c.bg_selection })
  set("LspReferenceRead", { bg = c.bg_selection })
  set("LspReferenceWrite", { bg = c.bg_visual })
  set("LspReferenceTarget", { fg = c.accent, underline = true })
  set("LspSignatureActiveParameter", { fg = c.accent, bg = c.bg_highlight, bold = true })
  set("LspCodeLens", { fg = c.fg_subtle, italic = true })
  set("LspCodeLensSeparator", { fg = c.border })
  set("LspInlayHint", { fg = c.fg_subtle, bg = c.bg_alt, italic = true })
  set("LspInfoBorder", { fg = c.border, bg = c.bg_float })

  return groups
end

return M
