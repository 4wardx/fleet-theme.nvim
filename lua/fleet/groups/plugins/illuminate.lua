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

  set("IlluminatedWordText", { bg = c.bg_selection })
  set("IlluminatedWordRead", { bg = c.bg_selection })
  set("IlluminatedWordWrite", { bg = c.bg_visual })

  return groups
end

return M
