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

  local lsp_links = {
    class = "@type",
    struct = "@type",
    interface = "@type",
    enum = "@type",
    typeParameter = "@type",
    typeAlias = "@type",
    enumMember = "@constant",
    ["function"] = "@function",
    method = "@function.method",
    macro = "@function.macro",
    variable = "@variable",
    parameter = "@variable.parameter",
    property = "@property",
    namespace = "@module",
    event = "@type",
    decorator = "@function",
    operator = "@operator",
    modifier = "@keyword",
  }
  for lsp_type, target in pairs(lsp_links) do
    link("@lsp.type." .. lsp_type, target)
  end
  set("@lsp.mod.deprecated", { fg = c.fg_muted, strikethrough = true })

  return groups
end

return M
