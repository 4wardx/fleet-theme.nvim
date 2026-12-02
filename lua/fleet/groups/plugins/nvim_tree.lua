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

  set("NvimTreeNormal", { fg = c.fg, bg = c.bg })
  set("NvimTreeNormalNC", { fg = c.fg, bg = c.bg })
  set("NvimTreeWinSeparator", { fg = c.border, bg = c.bg })
  set("NvimTreeRootFolder", { fg = c.accent, bold = true })
  set("NvimTreeFolderName", { fg = c.fg })
  set("NvimTreeOpenedFolderName", { fg = c.accent, bold = true })
  set("NvimTreeEmptyFolderName", { fg = c.fg_muted })
  set("NvimTreeFolderIcon", { fg = c.accent })
  set("NvimTreeFileIcon", { fg = c.fg_muted })
  set("NvimTreeOpenedFile", { fg = c.accent })
  set("NvimTreeSpecialFile", { fg = c.modified })
  set("NvimTreeSymlink", { fg = c.info })
  set("NvimTreeExecFile", { fg = c.success })
  set("NvimTreeImageFile", { fg = s.constant })
  set("NvimTreeIndentMarker", { fg = c.fg_subtle })
  set("NvimTreeCursorLine", { bg = c.bg_highlight })
  set("NvimTreeGitDirty", { fg = c.modified })
  set("NvimTreeGitNew", { fg = c.added })
  set("NvimTreeGitDeleted", { fg = c.deleted })
  set("NvimTreeGitStaged", { fg = c.success })
  set("NvimTreeGitMerge", { fg = c.error })
  set("NvimTreeGitRenamed", { fg = c.modified })
  set("NvimTreeGitIgnored", { fg = c.fg_subtle })
  set("NvimTreeWindowPicker", { fg = c.fg, bg = c.bg_visual, bold = true })

  return groups
end

return M
