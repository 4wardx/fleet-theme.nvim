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

  set("RenderMarkdownH1", { fg = s.title, bold = true })
  set("RenderMarkdownH2", { fg = s.type, bold = true })
  set("RenderMarkdownH3", { fg = s.func, bold = true })
  set("RenderMarkdownH4", { fg = s.constant, bold = true })
  set("RenderMarkdownH5", { fg = s.string, bold = true })
  set("RenderMarkdownH6", { fg = s.comment, bold = true })
  set("RenderMarkdownCode", { bg = c.bg_alt })
  set("RenderMarkdownCodeBorder", { fg = c.border, bg = c.bg_alt })
  set("RenderMarkdownCodeInfo", { fg = c.fg_muted, bg = c.bg_alt })
  set("RenderMarkdownCodeInline", { bg = c.bg_alt })
  set("RenderMarkdownBullet", { fg = c.accent })
  set("RenderMarkdownQuote", { fg = c.fg_muted })
  set("RenderMarkdownLink", { fg = s.link, underline = true })
  set("RenderMarkdownWikiLink", { fg = s.link, underline = true })
  set("RenderMarkdownDash", { fg = c.border })
  set("RenderMarkdownSign", { fg = c.border })
  set("RenderMarkdownUnchecked", { fg = c.error })
  set("RenderMarkdownChecked", { fg = c.success })
  set("RenderMarkdownTodo", { fg = s.title, bold = true })
  set("RenderMarkdownTableHead", { fg = s.title, bold = true })
  set("RenderMarkdownTableRow", { fg = c.fg })
  set("RenderMarkdownSuccess", { fg = c.success })
  set("RenderMarkdownInfo", { fg = c.info })
  set("RenderMarkdownHint", { fg = c.hint })
  set("RenderMarkdownWarn", { fg = c.warning })
  set("RenderMarkdownError", { fg = c.error })
  set("RenderMarkdownMath", { fg = s.string })
  set("RenderMarkdownHtmlComment", { fg = c.fg_subtle })
  set("RenderMarkdownIndent", { fg = c.fg_subtle })

  return groups
end

return M
