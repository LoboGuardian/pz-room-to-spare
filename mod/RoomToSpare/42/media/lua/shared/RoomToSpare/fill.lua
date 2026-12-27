-- Turns a weight and a capacity into what a fill bar shows.
-- No game calls here, so it can be tested outside the game.
local Fill = {}

Fill.NEAR_FROM = 0.75
Fill.FULL_FROM = 0.95

function Fill.ratio(weight, capacity)
    if not capacity or capacity <= 0 then return nil end
    return math.max(0, math.min(1, weight / capacity))
end

function Fill.level(ratio)
    if ratio >= Fill.FULL_FROM then return "full" end
    if ratio >= Fill.NEAR_FROM then return "near" end
    return "room"
end

return Fill
