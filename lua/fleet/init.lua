local M = {}

local config = require("fleet.config")

--- Public configuration table (mutated in place by `setup`).
M.config = config.options

---@param opts? Fleet.Config
function M.setup(opts)
  config.setup(opts)
end

local aliases = {
  auto = nil,
  dark = "dark",
  light = "light",
  ["fleet-dark"] = "dark",
  ["fleet-light"] = "light",
}

---@param variant string|nil
---@return string
function M.resolve_variant(variant)
  variant = variant or config.options.variant
  if variant == nil or variant == "auto" or variant == "fleet" or variant == "" then
    variant = vim.o.background == "light" and "light" or "dark"
  end

  variant = tostring(variant):lower():gsub("^fleet[-_ ]?", "")
  variant = aliases[variant] or variant

  if not require("fleet.palettes")[variant] then
    error(("fleet-theme.nvim: unknown variant %q"):format(variant))
  end
  return variant
end

---@param variant string|nil
---@return table
function M.get_palette(variant)
  return require("fleet.palettes")[M.resolve_variant(variant)]
end

--- Load one of the Fleet variants.
---@param variant string|nil "dark" or "light"
function M.load(variant)
  variant = M.resolve_variant(variant)
  local palette = require("fleet.palettes")[variant]

  vim.o.termguicolors = true
  vim.o.background = palette.appearance

  vim.cmd("highlight clear")
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end

  require("fleet.theme").apply(palette, config.options, variant)
  M.variant = variant
end

return M
