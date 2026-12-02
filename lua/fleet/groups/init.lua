local M = {}

local util = require("fleet.util")

--- Highlight modules that are always loaded.
M.core = {
  "editor",
  "syntax",
  "treesitter",
  "semantic_tokens",
  "lsp",
  "diagnostics",
}

--- lazy.nvim plugin name -> highlight module.
M.plugins = {
  ["bufferline.nvim"] = "bufferline",
  ["blink.cmp"] = "blink",
  ["nvim-cmp"] = "cmp",
  ["fzf-lua"] = "fzf",
  ["flash.nvim"] = "flash",
  ["gitsigns.nvim"] = "gitsigns",
  ["grug-far.nvim"] = "grug_far",
  ["lazy.nvim"] = "lazy",
  ["neo-tree.nvim"] = "neo_tree",
  ["nvim-tree.lua"] = "nvim_tree",
  ["telescope.nvim"] = "telescope",
  ["render-markdown.nvim"] = "render_markdown",
  ["which-key.nvim"] = "which_key",
  ["yanky.nvim"] = "yanky",
  ["nvim-treesitter-context"] = "treesitter_context",
  ["vim-illuminate"] = "illuminate",
  ["indent-blankline.nvim"] = "indent_blankline",
  ["rainbow-delimiters.nvim"] = "rainbow",
  ["nvim-dap"] = "dap",
  ["nvim-dap-ui"] = "dap",
}

local modules = {}
for _, name in pairs(M.plugins) do
  modules[name] = true
end
M.modules = vim.tbl_keys(modules)
table.sort(M.modules)

---@return table<string, boolean>|nil
local function detect_plugins()
  local ok, lazy = pcall(require, "lazy.core.config")
  if not ok then
    return nil
  end

  local installed = { lazy = true }
  for name in pairs(lazy.plugins or {}) do
    local module = M.plugins[name]
    if module then
      installed[module] = true
    end
  end
  return installed
end

---@param config Fleet.Config
---@return string[]
function M.enabled(config)
  local plugins = config.plugins or {}
  local installed = detect_plugins()
  local enabled = {}

  for _, module in ipairs(M.modules) do
    local value = plugins[module]
    if type(value) == "table" then
      value = value.enabled
    end

    local on
    if value ~= nil then
      on = not not value
    elseif plugins.all then
      on = true
    elseif plugins.auto and installed then
      on = installed[module] == true
    else
      on = false
    end

    if on then
      enabled[#enabled + 1] = module
    end
  end

  return enabled
end

---@param groups table
---@param overrides table|nil
local function apply_overrides(groups, overrides)
  for name, spec in pairs(overrides or {}) do
    if type(spec) == "string" then
      groups[name] = { link = spec }
    elseif spec.link then
      groups[name] = spec
    else
      local existing = groups[name]
      if existing and existing.link then
        existing = nil
      end
      groups[name] = vim.tbl_extend("force", existing or {}, spec)
    end
  end
end

---@param palette table
---@param config Fleet.Config
---@return table<string, table>
function M.setup(palette, config)
  local groups = {}

  for _, name in ipairs(M.core) do
    util.merge(groups, require("fleet.groups." .. name).get(palette, config))
  end

  for _, name in ipairs(M.enabled(config)) do
    util.merge(groups, require("fleet.groups.plugins." .. name).get(palette, config))
  end

  if config.on_highlights then
    config.on_highlights(groups, palette)
  end

  apply_overrides(groups, config.overrides)
  return groups
end

return M
