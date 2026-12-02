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

  link("GrugFarHelpHeader", "ModeMsg")
  link("GrugFarHelpHeaderKey", "Identifier")
  link("GrugFarHelpWinHeader", "Title")
  link("GrugFarHelpWinActionPrefix", "Title")
  link("GrugFarHelpWinActionText", "ModeMsg")
  link("GrugFarHelpWinActionKey", "Identifier")
  link("GrugFarHelpWinActionDescription", "NormalFloat")

  link("GrugFarInputLabel", "Title")
  link("GrugFarInputPlaceholder", "Comment")

  link("GrugFarResultsHeader", "Comment")
  link("GrugFarResultsStats", "Comment")
  link("GrugFarResultsActionMessage", "ModeMsg")
  link("GrugFarResultsMatch", "DiffText")
  link("GrugFarResultsMatchAdded", "DiffAdd")
  link("GrugFarResultsMatchRemoved", "DiffDelete")
  link("GrugFarResultsPath", "Underlined")
  link("GrugFarResultsLineNr", "LineNr")
  link("GrugFarResultsCursorLineNo", "CursorLineNr")
  link("GrugFarResultsColumnNr", "GrugFarResultsLineNr")
  link("GrugFarResultsNumbersSeparator", "GrugFarResultsLineNr")
  link("GrugFarResultsCmdHeader", "Underlined")
  link("GrugFarResultsNumberLabel", "Identifier")
  link("GrugFarResultsLongLineStr", "Comment")
  link("GrugFarResultsDiffSeparatorIndicator", "Normal")
  link("GrugFarVisualBufrange", "Visual")
  link("GrugFarCurrentMatch", "DiffText")

  set("GrugFarResultsChangeIndicator", { fg = c.modified })
  set("GrugFarResultsRemoveIndicator", { fg = c.deleted })
  set("GrugFarResultsAddIndicator", { fg = c.added })

  return groups
end

return M
