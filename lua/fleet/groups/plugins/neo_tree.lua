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

  set("NeoTreeNormal", { fg = c.fg, bg = c.bg })
  set("NeoTreeNormalNC", { fg = c.fg, bg = c.bg })
  set("NeoTreeWinSeparator", { fg = c.border, bg = c.bg })
  set("NeoTreeEndOfBuffer", { fg = c.bg, bg = c.bg })
  set("NeoTreeRootName", { fg = c.accent, bold = true })
  set("NeoTreeTitleBar", { fg = c.fg, bg = c.bg_alt, bold = true })
  set("NeoTreeDirectoryName", { fg = c.fg })
  set("NeoTreeDirectoryIcon", { fg = c.accent })
  set("NeoTreeFileName", { fg = c.fg })
  set("NeoTreeFileNameOpened", { fg = c.accent, bold = true })
  set("NeoTreeFileIcon", { fg = c.fg_muted })
  set("NeoTreeSymbolicLinkTarget", { fg = c.info })
  set("NeoTreeIndentMarker", { fg = c.fg_subtle })
  set("NeoTreeExpander", { fg = c.fg_muted })
  set("NeoTreeDotfile", { fg = c.fg_muted })
  set("NeoTreeHiddenByName", { fg = c.fg_subtle })
  set("NeoTreeIgnored", { fg = c.fg_subtle })
  set("NeoTreeCursorLine", { bg = c.bg_highlight })
  set("NeoTreeFloatBorder", { fg = c.border, bg = c.bg_float })
  set("NeoTreeFloatTitle", { fg = c.accent, bg = c.bg_float, bold = true })
  set("NeoTreeFloatNormal", { fg = c.fg, bg = c.bg_float })
  set("NeoTreeMessage", { fg = c.fg_muted, italic = true })
  set("NeoTreeModified", { fg = c.modified })
  set("NeoTreeGitAdded", { fg = c.added })
  set("NeoTreeGitModified", { fg = c.modified })
  set("NeoTreeGitDeleted", { fg = c.deleted })
  set("NeoTreeGitRenamed", { fg = c.modified })
  set("NeoTreeGitStaged", { fg = c.success })
  set("NeoTreeGitUnstaged", { fg = c.warning })
  set("NeoTreeGitUntracked", { fg = c.hint })
  set("NeoTreeGitIgnored", { fg = c.fg_subtle })
  set("NeoTreeGitConflict", { fg = c.error, bold = true })
  set("NeoTreeDimText", { fg = c.fg_subtle })

  return groups
end

return M
