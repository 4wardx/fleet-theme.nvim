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

  set("LazyNormal", { fg = c.fg, bg = c.bg_float })
  set("LazyButton", { fg = c.fg, bg = c.bg_alt })
  set("LazyButtonActive", { fg = c.fg, bg = c.bg_visual, bold = true })
  set("LazyH1", { fg = c.bg, bg = c.accent, bold = true })
  set("LazyH2", { fg = c.accent, bold = true })
  set("LazySpecial", { fg = s.func })
  set("LazyProgressDone", { fg = c.success })
  set("LazyProgressTodo", { fg = c.border })
  set("LazyCommit", { fg = c.modified })
  set("LazyCommitIssue", { fg = c.deleted })
  set("LazyReasonPlugin", { fg = c.accent })
  set("LazyReasonEvent", { fg = c.warning })
  set("LazyReasonFt", { fg = c.success })
  set("LazyReasonKeys", { fg = c.info })
  set("LazyReasonCmd", { fg = s.func })
  set("LazyReasonSource", { fg = c.fg_muted })
  set("LazyReasonRuntime", { fg = c.fg_muted })
  set("LazyReasonStart", { fg = c.fg_muted })
  set("LazyDimmed", { fg = c.fg_muted })
  set("LazyDir", { fg = c.accent })
  set("LazyUrl", { fg = s.link, underline = true })
  set("LazyNoCond", { fg = c.fg_subtle })
  set("LazyValue", { fg = s.constant })
  set("LazyLocal", { fg = c.warning })
  set("LazyComment", { fg = s.comment })
  set("LazyString", { fg = s.string })
  set("LazyOperator", { fg = s.operator })
  set("LazyError", { fg = c.error })
  set("LazyWarning", { fg = c.warning })

  return groups
end

return M
