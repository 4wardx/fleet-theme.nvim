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

  set("BufferLineFill", { bg = c.bg })
  set("BufferLineBackground", { fg = c.fg_muted, bg = c.bg })
  set("BufferLineBuffer", { fg = c.fg_muted, bg = c.bg })
  set("BufferLineBufferVisible", { fg = c.fg_muted, bg = c.bg })
  set("BufferLineBufferSelected", { fg = c.fg, bg = c.bg, bold = true })
  set("BufferLineTab", { fg = c.fg_muted, bg = c.bg })
  set("BufferLineTabSelected", { fg = c.fg, bg = c.bg })
  set("BufferLineTabClose", { fg = c.fg_muted, bg = c.bg })
  set("BufferLineTabSeparator", { fg = c.border, bg = c.bg })
  set("BufferLineTabSeparatorSelected", { fg = c.border, bg = c.bg })
  set("BufferLineSeparator", { fg = c.border, bg = c.bg })
  set("BufferLineSeparatorSelected", { fg = c.border, bg = c.bg })
  set("BufferLineIndicatorSelected", { fg = c.accent, bg = c.bg })
  set("BufferLineIndicatorVisible", { fg = c.bg, bg = c.bg })
  set("BufferLineModified", { fg = c.modified, bg = c.bg })
  set("BufferLineModifiedSelected", { fg = c.modified, bg = c.bg })
  set("BufferLineModifiedVisible", { fg = c.modified, bg = c.bg })
  set("BufferLineDuplicate", { fg = c.fg_subtle, bg = c.bg, italic = true })
  set("BufferLineDuplicateSelected", { fg = c.fg_subtle, bg = c.bg, italic = true })
  set("BufferLineCloseButton", { fg = c.fg_muted, bg = c.bg })
  set("BufferLineCloseButtonSelected", { fg = c.error, bg = c.bg })
  set("BufferLineCloseButtonVisible", { fg = c.fg_muted, bg = c.bg })
  set("BufferLinePick", { fg = c.error, bg = c.bg, bold = true })
  set("BufferLinePickSelected", { fg = c.error, bg = c.bg, bold = true })
  set("BufferLinePickVisible", { fg = c.error, bg = c.bg, bold = true })
  set("BufferLineDiagnostic", { fg = c.fg_muted, bg = c.bg })
  set("BufferLineDiagnosticSelected", { fg = c.fg, bg = c.bg })
  set("BufferLineDiagnosticVisible", { fg = c.fg_muted, bg = c.bg })
  set("BufferLineError", { fg = c.error, bg = c.bg })
  set("BufferLineErrorSelected", { fg = c.error, bg = c.bg })
  set("BufferLineErrorDiagnostic", { fg = c.error, bg = c.bg })
  set("BufferLineErrorDiagnosticSelected", { fg = c.error, bg = c.bg })
  set("BufferLineWarning", { fg = c.warning, bg = c.bg })
  set("BufferLineWarningSelected", { fg = c.warning, bg = c.bg })
  set("BufferLineWarningDiagnostic", { fg = c.warning, bg = c.bg })
  set("BufferLineWarningDiagnosticSelected", { fg = c.warning, bg = c.bg })
  set("BufferLineInfo", { fg = c.info, bg = c.bg })
  set("BufferLineInfoSelected", { fg = c.info, bg = c.bg })
  set("BufferLineInfoDiagnostic", { fg = c.info, bg = c.bg })
  set("BufferLineInfoDiagnosticSelected", { fg = c.info, bg = c.bg })
  set("BufferLineHint", { fg = c.hint, bg = c.bg })
  set("BufferLineHintSelected", { fg = c.hint, bg = c.bg })
  set("BufferLineHintDiagnostic", { fg = c.hint, bg = c.bg })
  set("BufferLineHintDiagnosticSelected", { fg = c.hint, bg = c.bg })
  set("BufferLineNumbers", { fg = c.fg_muted, bg = c.bg })
  set("BufferLineNumbersSelected", { fg = c.fg, bg = c.bg })
  set("BufferLineOffsetSeparator", { fg = c.border, bg = c.bg })
  set("BufferLineTruncMarker", { fg = c.fg_subtle, bg = c.bg })

  return groups
end

return M
