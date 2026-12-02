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

  set("GitSignsAdd", { fg = c.added })
  set("GitSignsChange", { fg = c.modified })
  set("GitSignsDelete", { fg = c.deleted })
  set("GitSignsTopdelete", { fg = c.deleted })
  set("GitSignsChangedelete", { fg = c.modified })
  set("GitSignsUntracked", { fg = c.hint })
  set("GitSignsAddNr", { fg = c.added })
  set("GitSignsChangeNr", { fg = c.modified })
  set("GitSignsDeleteNr", { fg = c.deleted })
  set("GitSignsTopdeleteNr", { fg = c.deleted })
  set("GitSignsChangedeleteNr", { fg = c.modified })
  set("GitSignsUntrackedNr", { fg = c.hint })
  set("GitSignsAddLn", { bg = c.added_bg })
  set("GitSignsChangeLn", { bg = c.modified_bg })
  set("GitSignsDeleteLn", { bg = c.deleted_bg })
  set("GitSignsAddInline", { bg = c.added_bg })
  set("GitSignsChangeInline", { bg = c.modified_bg })
  set("GitSignsDeleteInline", { bg = c.deleted_bg })
  set("GitSignsCurrentLineBlame", { fg = c.fg_subtle, italic = true })

  return groups
end

return M
