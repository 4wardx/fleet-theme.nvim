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

  set("DapBreakpoint", { fg = c.error })
  set("DapBreakpointCondition", { fg = c.warning })
  set("DapLogPoint", { fg = c.info })
  set("DapStopped", { fg = c.success })
  set("DapUIVariable", { fg = c.fg })
  set("DapUIScope", { fg = c.accent })
  set("DapUIType", { fg = s.type })
  set("DapUIModifiedValue", { fg = c.warning, bold = true })
  set("DapUIDecoration", { fg = c.accent })
  set("DapUIThread", { fg = c.success })
  set("DapUIStoppedThread", { fg = c.warning })
  set("DapUISource", { fg = s.link })
  set("DapUILineNumber", { fg = c.accent })
  set("DapUIFloatBorder", { fg = c.border, bg = c.bg_float })
  set("DapUIWatchesEmpty", { fg = c.error })
  set("DapUIWatchesValue", { fg = c.success })
  set("DapUIWatchesError", { fg = c.error })
  set("DapUIBreakpointsPath", { fg = c.accent })
  set("DapUIBreakpointsInfo", { fg = c.info })
  set("DapUIBreakpointsCurrentLine", { fg = c.warning, bold = true })
  set("DapUIBreakpointsDisabledLine", { fg = c.fg_subtle })
  set("DapUIStepOver", { fg = c.accent })
  set("DapUIStepInto", { fg = c.accent })
  set("DapUIStepBack", { fg = c.accent })
  set("DapUIStepOut", { fg = c.accent })
  set("DapUIStop", { fg = c.error })
  set("DapUIPlayPause", { fg = c.success })
  set("DapUIRestart", { fg = c.success })
  set("DapUIUnavailable", { fg = c.fg_subtle })

  return groups
end

return M
