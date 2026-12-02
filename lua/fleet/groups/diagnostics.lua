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

  set("DiagnosticError", { fg = c.error })
  set("DiagnosticWarn", { fg = c.warning })
  set("DiagnosticInfo", { fg = c.info })
  set("DiagnosticHint", { fg = c.hint })
  set("DiagnosticOk", { fg = c.success })
  set("DiagnosticDeprecated", { fg = c.fg_muted, strikethrough = true })
  set("DiagnosticUnnecessary", { fg = c.fg_subtle })
  set("DiagnosticVirtualTextError", { fg = c.error, bg = c.error_bg })
  set("DiagnosticVirtualTextWarn", { fg = c.warning, bg = c.warning_bg })
  set("DiagnosticVirtualTextInfo", { fg = c.info, bg = c.info_bg })
  set("DiagnosticVirtualTextHint", { fg = c.hint, bg = c.hint_bg })
  set("DiagnosticVirtualTextOk", { fg = c.success, bg = c.success_bg })
  set("DiagnosticVirtualLinesError", { fg = c.error, bg = c.error_bg })
  set("DiagnosticVirtualLinesWarn", { fg = c.warning, bg = c.warning_bg })
  set("DiagnosticVirtualLinesInfo", { fg = c.info, bg = c.info_bg })
  set("DiagnosticVirtualLinesHint", { fg = c.hint, bg = c.hint_bg })
  set("DiagnosticVirtualLinesOk", { fg = c.success, bg = c.success_bg })
  set("DiagnosticUnderlineError", { sp = c.error, undercurl = true })
  set("DiagnosticUnderlineWarn", { sp = c.warning, undercurl = true })
  set("DiagnosticUnderlineInfo", { sp = c.info, undercurl = true })
  set("DiagnosticUnderlineHint", { sp = c.hint, undercurl = true })
  set("DiagnosticUnderlineOk", { sp = c.success, undercurl = true })
  set("DiagnosticFloatingError", { fg = c.error, bg = c.bg_float })
  set("DiagnosticFloatingWarn", { fg = c.warning, bg = c.bg_float })
  set("DiagnosticFloatingInfo", { fg = c.info, bg = c.bg_float })
  set("DiagnosticFloatingHint", { fg = c.hint, bg = c.bg_float })
  set("DiagnosticFloatingOk", { fg = c.success, bg = c.bg_float })
  set("DiagnosticSignError", { fg = c.error })
  set("DiagnosticSignWarn", { fg = c.warning })
  set("DiagnosticSignInfo", { fg = c.info })
  set("DiagnosticSignHint", { fg = c.hint })
  set("DiagnosticSignOk", { fg = c.success })

  return groups
end

return M
