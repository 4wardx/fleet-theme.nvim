local M = {}

---@param dst table
---@param src table
---@return table
function M.merge(dst, src)
  for name, spec in pairs(src) do
    dst[name] = spec
  end
  return dst
end

---@param groups table
function M.apply(groups)
  for name, spec in pairs(groups) do
    if type(spec) == "string" then
      spec = { link = spec }
    end
    vim.api.nvim_set_hl(0, name, spec)
  end
end

return M
