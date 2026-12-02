local M = {}

---@param palette table
function M.get(palette)
  local c = palette.colors
  local s = palette.syntax

  return {
    Text = c.fg_muted,
    Method = s.func,
    Function = s.func,
    Constructor = s.constructor,
    Field = s.property,
    Variable = s.variable,
    Class = s.type,
    Interface = s.type,
    Module = s.type,
    Property = s.property,
    Unit = s.constant,
    Value = s.constant,
    Enum = s.enum,
    Keyword = s.keyword,
    Snippet = s.string,
    Color = s.attribute,
    File = c.fg,
    Reference = c.accent,
    Folder = c.accent,
    EnumMember = s.constant,
    Constant = s.constant,
    Struct = s.type,
    Event = s.type,
    Operator = s.operator,
    TypeParameter = s.type,
  }
end

return M
