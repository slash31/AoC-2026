
local SOLUTIONS = "/aoc/solutions"
local RELAY_URL = "http://127.0.0.1:9001/answer"

package.path = SOLUTIONS .. "/?.lua;" .. package.path
local runner = require("lib.runner")

local function header(applet, name, default)
  local h = applet.headers[name]
  return (h and h[0]) or default
end

local function relay(r)
  local body = r.answer or r.error or ""
  local hc = core.httpclient()
  local res = hc:post({
    url = RELAY_URL,
    timeout = 5000,
    headers = {
      ["content-type"] = { "text/plain" },
      ["x-aoc-day"] = { tostring(r.day) },
      ["x-aoc-part"] = { tostring(r.part) },
      ["x-aoc-data"] = { r.dataset },
      ["x-aoc-ms"] = { string.format("%.3f", r.ms or 0) },
    },
    body = body,
  })
  return res and res.status or "no response"
end

core.register_service("aoc", "http", function(applet)
  local day, part = applet.path:match("^/day/(%d+)/part/([12])/?$")
  if not day then
    day = applet.path:match("^/day/(%d+)/?$")
  end
  day = tonumber(day)

  local dataset = header(applet, "x-aoc-data", "unknown")
  local input = applet:receive() or ""
  local parts = part and { tonumber(part) } or { 1, 2 }

  local out = {}
  for _, p in ipairs(parts) do
    local r = runner.run(SOLUTIONS, day, p, input, dataset)
    out[#out + 1] = runner.format(r) .. "  relay: " .. tostring(relay(r))
    core.Info(string.format("aoc day=%d part=%d data=%s ms=%.3f",
      day, p, dataset, r.ms or 0))
  end

  local body = table.concat(out, "\n") .. "\n"
  applet:set_status(200)
  applet:add_header("content-type", "text/plain")
  applet:add_header("content-length", tostring(#body))
  applet:start_response()
  applet:send(body)
end)
