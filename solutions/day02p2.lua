local M = {}

local COLORS = "roygbv"

function M.solve(input)
  local counts = { [0] = 0, 0, 0, 0, 0, 0 }
  local n = 0
  for c in input:gmatch("[roygbv]") do
    local i = COLORS:find(c, 1, true) - 1
    counts[i] = counts[i] + 1
    n = n + 1
  end

  local pos, total = 0, 0
  for _ = 1, n do
    for back = 0, 5 do
      local target = (pos - back) % 6
      if counts[target] > 0 then
        counts[target] = counts[target] - 1
        total = total + 6 - back
        pos = target
        break
      end
    end
  end
  return total
end

return M
