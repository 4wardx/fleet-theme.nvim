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

  set("RainbowDelimiterRed", { fg = c.error })
  set("RainbowDelimiterYellow", { fg = s.number })
  set("RainbowDelimiterBlue", { fg = s.type })
  set("RainbowDelimiterOrange", { fg = s.string_special })
  set("RainbowDelimiterGreen", { fg = s.function_special })
  set("RainbowDelimiterViolet", { fg = s.constant })
  set("RainbowDelimiterCyan", { fg = s.keyword })

  return groups
end

return M
