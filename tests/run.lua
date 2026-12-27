-- Run from the repo root: lua tests/run.lua
package.path = "mod/RoomToSpare/42/media/lua/shared/?.lua;"
    .. "mod/RoomToSpare/42/media/lua/client/?.lua;" .. package.path

local Fill = require "RoomToSpare/fill"

local function check(actual, expected, what)
    if actual ~= expected then
        error(what .. ": expected " .. tostring(expected)
            .. ", got " .. tostring(actual), 2)
    end
end

check(Fill.ratio(0, 20), 0, "empty")
check(Fill.ratio(5, 20), 0.25, "quarter")
check(Fill.ratio(30, 20), 1, "overfull is clamped")
check(Fill.ratio(1, 0), nil, "zero capacity")
check(Fill.ratio(1, nil), nil, "missing capacity")
check(Fill.level(0.74), "room", "below amber")
check(Fill.level(0.75), "near", "amber starts")
check(Fill.level(0.94), "near", "below red")
check(Fill.level(Fill.ratio(19, 20)), "full", "red starts")

print("ok")
