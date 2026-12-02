local M = {}

---@param palette table
---@param opts table
function M.get(palette, opts)
  local c = palette.colors
  local s = palette.syntax
  local styles = palette.styles
  local comment_italic = opts.italic_comments or styles.comment_italic

  local groups = {}

  local function set(name, spec)
    groups[name] = spec
  end

  local function link(name, target)
    groups[name] = { link = target }
  end

  set("Comment", { fg = s.comment, italic = comment_italic })
  set("Constant", { fg = s.constant })
  set("String", { fg = s.string })
  link("Character", "String")
  set("Number", { fg = s.number })
  set("Boolean", { fg = s.boolean })
  link("Float", "Number")
  set("Identifier", { fg = s.variable })
  set("Function", { fg = s.func })
  set("Statement", { fg = s.keyword })
  link("Conditional", "Statement")
  link("Repeat", "Statement")
  link("Keyword", "Statement")
  link("Exception", "Statement")
  set("Label", { fg = s.label })
  set("Operator", { fg = s.operator })
  set("PreProc", { fg = s.preproc })
  link("Include", "PreProc")
  link("Define", "PreProc")
  link("Macro", "PreProc")
  link("PreCondit", "PreProc")
  set("Type", { fg = s.type })
  link("StorageClass", "Type")
  link("Structure", "Type")
  link("Typedef", "Type")
  set("Special", { fg = s.function_special })
  set("SpecialChar", { fg = s.string_escape })
  set("Tag", { fg = s.tag })
  set("Delimiter", { fg = s.punctuation })
  set("SpecialComment", { fg = s.comment_doc, italic = comment_italic })
  set("Debug", { fg = s.function_special })
  set("Underlined", { fg = s.link, underline = true })
  set("Ignore", { fg = c.fg_subtle })
  set("Error", { fg = c.error })
  set("Todo", { fg = s.title, bold = true })

  return groups
end

return M
