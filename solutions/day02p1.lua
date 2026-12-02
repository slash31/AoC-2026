local M = {}

local COLORS = "roygbv"
local index = {}

for i = 1, #COLORS do index[COLORS:sub(i, i)] = i - 1 end

function M.step(cur, c)
  return (index[c] - cur - 1) % 6 + 1
end

function M.solve(input)
  local pos, total = 0, 0
  for c in input:gmatch("[roygbv]") do
    local d = M.step(pos, c)
    total = total + d
    pos = (pos + d) % 6
  end
  return total
end

return M
