local M = {}

---@class Fleet.Config
---@field variant? "dark"|"light"
---@field transparent? boolean
---@field terminal_colors? boolean
---@field italic_comments? boolean
---@field overrides? table<string, table|string>
---@field on_highlights? fun(highlights: table, palette: table)
---@field plugins? table

M.defaults = {
  --- Force a variant: "dark" or "light".
  --- When nil, `:colorscheme fleet` follows 'background'.
  variant = nil,

  --- Disable the editor background.
  transparent = false,

  --- Configure Neovim's builtin terminal colours.
  terminal_colors = true,

  --- Draw comments in italics (Fleet itself uses upright comments).
  italic_comments = false,

  --- Override or extend any highlight group, e.g.
  --- `overrides = { Normal = { bg = "#000000" } }`.
  overrides = {},

  --- Called after the built-in groups are built and before `overrides`.
  --- Mutate the `highlights` table directly.
  on_highlights = nil,

  plugins = {
    --- Generate every plugin integration, regardless of what is installed.
    all = package.loaded.lazy == nil,

    --- Detect installed plugins through lazy.nvim and only add their
    --- highlight groups. Individual integrations can be forced on or off,
    --- e.g. `plugins = { blink = false, telescope = true }`.
    auto = true,
  },
}

M.options = vim.deepcopy(M.defaults)

---@param opts? Fleet.Config
function M.setup(opts)
  local merged = vim.tbl_deep_extend("force", {}, M.defaults, opts or {})
  -- Keep the same table so existing references to `require("fleet").config`
  -- stay valid after setup.
  for key in pairs(M.options) do
    M.options[key] = nil
  end
  for key, value in pairs(merged) do
    M.options[key] = value
  end
end

return M
