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

  set("FzfLuaNormal", { fg = c.fg, bg = c.bg_float })
  set("FzfLuaBorder", { fg = c.border, bg = c.bg_float })
  set("FzfLuaTitle", { fg = c.accent, bg = c.bg_float, bold = true })
  set("FzfLuaTitleFlags", { fg = c.warning })
  set("FzfLuaTitleInfo", { fg = c.info })
  set("FzfLuaTitleCount", { fg = c.accent })
  set("FzfLuaHeaderBind", { fg = c.accent })
  set("FzfLuaHeaderText", { fg = c.fg_muted })
  set("FzfLuaPath", { fg = c.fg })
  set("FzfLuaDirPart", { fg = c.accent })
  set("FzfLuaFilePart", { fg = c.fg })
  set("FzfLuaBufName", { fg = c.fg })
  set("FzfLuaBufNr", { fg = c.fg_muted })
  set("FzfLuaBufFlagCur", { fg = c.error })
  set("FzfLuaBufFlagAlt", { fg = c.accent })
  set("FzfLuaTabTitle", { fg = c.accent })
  set("FzfLuaTabMarker", { fg = c.warning })
  set("FzfLuaFzfMatch", { fg = c.accent, bold = true })
  set("FzfLuaFzfPointer", { fg = c.error })
  set("FzfLuaFzfMarker", { fg = c.warning })
  set("FzfLuaFzfInfo", { fg = c.fg_muted })
  set("FzfLuaFzfPrompt", { fg = c.accent })
  set("FzfLuaFzfBorder", { fg = c.border })
  set("FzfLuaCursorLine", { bg = c.bg_visual })
  set("FzfLuaCursorLineNr", { fg = c.accent })
  set("FzfLuaSearch", { fg = c.bg, bg = c.bg_search })
  set("FzfLuaWin", { fg = c.fg, bg = c.bg_float })

  return groups
end

return M
