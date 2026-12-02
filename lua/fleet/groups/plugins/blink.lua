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
  set("BlinkCmpMenu", { fg = c.fg, bg = c.bg_float })
  set("BlinkCmpMenuBorder", { fg = c.border, bg = c.bg_float })
  set("BlinkCmpMenuSelection", { fg = c.fg, bg = c.bg_visual, bold = true })
  set("BlinkCmpScrollBarThumb", { bg = c.border })
  set("BlinkCmpScrollBarGutter", { bg = c.bg_alt })
  set("BlinkCmpLabel", { fg = c.fg })
  set("BlinkCmpLabelDeprecated", { fg = c.fg_subtle, strikethrough = true })
  set("BlinkCmpLabelMatch", { fg = c.accent, bold = true })
  set("BlinkCmpLabelDetail", { fg = c.fg_muted })
  set("BlinkCmpLabelDescription", { fg = c.fg_muted })
  set("BlinkCmpKind", { fg = c.fg_muted })
  set("BlinkCmpSource", { fg = c.fg_subtle })
  set("BlinkCmpGhostText", { fg = c.fg_subtle, italic = true })
  set("BlinkCmpDoc", { fg = c.fg, bg = c.bg_float })
  set("BlinkCmpDocBorder", { fg = c.border, bg = c.bg_float })
  set("BlinkCmpDocSeparator", { fg = c.border, bg = c.bg_float })
  set("BlinkCmpDocCursorLine", { bg = c.bg_visual })
  set("BlinkCmpSignatureHelp", { fg = c.fg, bg = c.bg_float })
  set("BlinkCmpSignatureHelpBorder", { fg = c.border, bg = c.bg_float })
  set("BlinkCmpSignatureHelpActiveParameter", { fg = c.accent, bold = true })
  for kind, color in pairs(kinds) do
    set("BlinkCmpKind" .. kind, { fg = color })
  end

  return groups
end

return M
