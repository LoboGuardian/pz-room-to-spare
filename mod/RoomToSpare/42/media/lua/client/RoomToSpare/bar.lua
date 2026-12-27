-- Draws one fill bar on any UI element that has drawRect.
local Fill = require "RoomToSpare/fill"

local Bar = { HEIGHT = 3 }

local function color(level)
    if level == "near" then return 1, 0.7, 0.1 end
    local core = getCore()
    local c = level == "full" and core:getBadHighlitedColor()
        or core:getGoodHighlitedColor()
    return c:getR(), c:getG(), c:getB()
end

function Bar.draw(target, x, y, width, ratio)
    target:drawRect(x, y, width, Bar.HEIGHT, 0.8, 0.1, 0.1, 0.1)
    target:drawRect(x, y, width * ratio, Bar.HEIGHT, 1,
        color(Fill.level(ratio)))
end

return Bar
