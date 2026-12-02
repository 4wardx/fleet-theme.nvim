local M = {}

---@param palette table
---@param opts table
function M.get(palette, opts)
  local c = palette.colors
  local s = palette.syntax
  local styles = palette.styles
  local bg = c.bg
  if opts.transparent then
    bg = nil
  end
  local shadow_bg = palette.appearance == "light" and c.border or c.bg

  local groups = {}

  local function set(name, spec)
    groups[name] = spec
  end

  local function link(name, target)
    groups[name] = { link = target }
  end

  --- Editor
  set("Normal", { fg = c.fg, bg = bg })
  set("NormalNC", { fg = c.fg_muted, bg = bg })
  set("NormalFloat", { fg = c.fg, bg = c.bg_float })
  set("FloatBorder", { fg = c.border, bg = c.bg_float })
  set("FloatTitle", { fg = c.accent, bg = c.bg_float, bold = true })
  set("FloatFooter", { fg = c.fg_muted, bg = c.bg_float })
  set("FloatShadow", { bg = shadow_bg })
  set("FloatShadowThrough", { bg = shadow_bg })
  set("Cursor", { fg = c.bg, bg = c.accent })
  link("lCursor", "Cursor")
  link("CursorIM", "Cursor")
  link("TermCursor", "Cursor")
  set("TermCursorNC", { fg = c.bg, bg = c.fg_muted })
  set("CursorLine", { bg = c.bg_highlight })
  set("CursorColumn", { bg = c.bg_highlight })
  set("ColorColumn", { bg = c.bg_alt })
  set("LineNr", { fg = c.fg_linenr })
  set("LineNrAbove", { fg = c.fg_linenr })
  set("LineNrBelow", { fg = c.fg_linenr })
  set("CursorLineNr", { fg = c.fg_linenr_active, bg = c.bg_highlight, bold = true })
  set("CursorLineSign", { bg = c.bg_highlight })
  set("CursorLineFold", { bg = c.bg_highlight })
  set("SignColumn", { fg = c.fg_linenr, bg = bg })
  set("StatusColumn", { fg = c.fg_linenr })
  set("FoldColumn", { fg = c.fg_subtle, bg = bg })
  set("Folded", { fg = c.fg_muted, bg = c.bg_alt })
  set("EndOfBuffer", { fg = c.bg, bg = bg })
  set("NonText", { fg = c.fg_subtle })
  set("SpecialKey", { fg = c.fg_subtle })
  set("Whitespace", { fg = c.fg_subtle })
  set("Conceal", { fg = c.fg_subtle })
  set("Directory", { fg = c.accent })
  set("Title", { fg = s.title, bold = styles.title_bold })
  set("ModeMsg", { fg = c.fg, bold = true })
  set("MoreMsg", { fg = c.accent })
  set("Question", { fg = c.success })
  set("ErrorMsg", { fg = c.error, bold = true })
  set("WarningMsg", { fg = c.warning })
  set("MsgArea", { fg = c.fg, bg = bg })
  set("MsgSeparator", { fg = c.border, bg = bg })
  set("OkMsg", { fg = c.success })
  set("StderrMsg", { fg = c.error })
  set("StdoutMsg", { fg = c.fg_muted })
  set("WildMenu", { fg = c.fg, bg = c.bg_visual, bold = true })
  set("QuickFixLine", { bg = c.bg_highlight })
  set("WinSeparator", { fg = c.border })
  link("VertSplit", "WinSeparator")
  --- Search, completion and selection
  set("Search", { fg = c.fg, bg = c.bg_search })
  set("IncSearch", { fg = c.bg, bg = c.accent_strong, bold = true })
  link("CurSearch", "IncSearch")
  set("Substitute", { fg = c.bg, bg = c.warning })
  set("Visual", { bg = c.bg_visual })
  set("VisualNOS", { bg = c.bg_visual })
  set("MatchParen", { fg = c.accent_strong, bg = c.bg_visual, bold = true })
  set("SnippetTabstop", { bg = c.bg_selection })
  set("SnippetTabstopActive", { bg = c.bg_visual })
  set("Pmenu", { fg = c.fg, bg = c.bg_float })
  set("PmenuSel", { fg = c.fg, bg = c.bg_visual, bold = true })
  set("PmenuKind", { fg = s.type, bg = c.bg_float })
  set("PmenuKindSel", { fg = s.type, bg = c.bg_visual })
  set("PmenuExtra", { fg = c.fg_muted, bg = c.bg_float })
  set("PmenuExtraSel", { fg = c.fg_muted, bg = c.bg_visual })
  set("PmenuMatch", { fg = c.accent, bg = c.bg_float, bold = true })
  set("PmenuMatchSel", { fg = c.accent_strong, bg = c.bg_visual, bold = true })
  set("PmenuSbar", { bg = c.bg_alt })
  set("PmenuThumb", { bg = c.border })
  set("PmenuBorder", { fg = c.border, bg = c.bg_float })
  set("PmenuShadow", { bg = shadow_bg })
  set("PmenuShadowThrough", { bg = shadow_bg })
  set("ComplMatchIns", { fg = c.accent, bold = true })
  set("PreInsert", { fg = c.fg_muted, italic = true })
  set("ComplHint", { fg = c.fg_muted, italic = true })
  set("ComplHintMore", { fg = c.fg_subtle })
  --- Status line and tab line
  set("StatusLine", { fg = c.fg, bg = c.bg })
  set("StatusLineNC", { fg = c.fg_muted, bg = c.bg_alt })
  set("StatusLineTerm", { fg = c.fg, bg = c.bg })
  set("StatusLineTermNC", { fg = c.fg_muted, bg = c.bg_alt })
  set("TabLine", { fg = c.fg_muted, bg = c.bg_dark })
  set("TabLineFill", { bg = c.bg_dark })
  set("TabLineSel", { fg = c.fg, bg = c.bg, bold = true })
  set("WinBar", { fg = c.fg, bg = c.bg })
  set("WinBarNC", { fg = c.fg_muted, bg = c.bg_alt })
  --- Spelling and diffs
  set("SpellBad", { sp = c.error, undercurl = true })
  set("SpellCap", { sp = c.warning, undercurl = true })
  set("SpellLocal", { sp = c.info, undercurl = true })
  set("SpellRare", { sp = c.hint, undercurl = true })
  set("DiffAdd", { fg = c.fg, bg = c.added_bg })
  set("DiffChange", { fg = c.fg, bg = c.modified_bg })
  set("DiffDelete", { fg = c.fg, bg = c.deleted_bg })
  set("DiffText", { fg = c.bg, bg = c.modified, bold = true })
  link("DiffTextAdd", "DiffText")
  set("Added", { fg = c.added })
  set("Changed", { fg = c.modified })
  set("Removed", { fg = c.deleted })
  link("diffAdded", "Added")
  link("diffRemoved", "Removed")
  link("diffChanged", "Changed")
  set("diffFile", { fg = c.accent })
  set("diffLine", { fg = c.fg_muted })
  set("diffNewFile", { fg = c.success })
  set("diffOldFile", { fg = c.warning })
  set("diffIndexLine", { fg = c.modified })
  --- Health and help
  set("healthError", { fg = c.error })
  set("healthWarning", { fg = c.warning })
  set("healthSuccess", { fg = c.success })
  set("healthDeprecated", { fg = c.warning })
  set("helpCommand", { fg = c.accent })
  set("helpExample", { fg = c.fg_muted })
  set("helpSpecial", { fg = s.keyword })
  set("helpHyperTextEntry", { fg = s.func })
  set("helpHyperTextJump", { fg = c.accent, underline = true })
  set("helpURL", { fg = c.accent, underline = true })
  set("helpHeadline", { fg = s.title, bold = true })
  set("helpHeader", { fg = s.title, bold = true })
  set("helpOption", { fg = s.type })
  set("helpNote", { fg = c.fg_muted })
  set("helpVim", { fg = s.constant })

  --- Statusline user highlights and GUI-only groups
  local user_colors = {
    c.accent,
    c.success,
    c.warning,
    c.error,
    c.info,
    s.type,
    s.constant,
    s.string,
    c.fg_muted,
  }
  for index, color in ipairs(user_colors) do
    set("User" .. index, { fg = color })
  end
  set("Menu", { fg = c.fg, bg = c.bg_alt })
  set("Scrollbar", { fg = c.border, bg = c.bg })
  set("Tooltip", { fg = c.fg, bg = c.bg_float })

  return groups
end

return M
