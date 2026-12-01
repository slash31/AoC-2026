local util = require("lib.util")
local M = {}

function M.count(input)
  local counts = {}
  for _, id in ipairs(util.ints(input)) do
    counts[id] = (counts[id] or 0) + 1
  end
  return counts
end

function M.ranked(input)
  local list = {}
  for id, n in pairs(M.count(input)) do
    list[#list + 1] = { id = id, n = n }
  end
  table.sort(list, function(a, b)
    if a.n ~= b.n then return a.n > b.n end
    return a.id < b.id
  end)
  return list
end

function M.solve(input)
  local r = M.ranked(input)
  return r[#r].id * r[#r-1].id * r[#r-2].id
end

return M
