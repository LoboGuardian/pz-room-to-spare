-- Draws a fill bar along the bottom of each container button.
local Fill = require "RoomToSpare/fill"

local Bar = require "RoomToSpare/bar"

local INSET = 2

-- For the main inventory button the game copies the capacity of whatever
-- container was selected before, so ask as the window header does.
local function capacityOf(button, playerNum)
    local main = getSpecificPlayer(playerNum):getInventory()
    if button.inventory == main then return main:getMaxWeight() end
    return button.capacity
end

-- Reads the button on every draw: the game reuses buttons for other
-- containers, and weights change while items move.
local function drawBar(button, playerNum)
    if not button.inventory then return end
    local ratio = Fill.ratio(
        button.inventory:getCapacityWeight(),
        capacityOf(button, playerNum))
    if not ratio then return end
    Bar.draw(button, INSET, button.height - Bar.HEIGHT - INSET,
        button.width - INSET * 2, ratio)
end

-- Wraps this button's render once; a reused button keeps the wrapper.
local function attach(button, playerNum)
    if button.roomToSpareBar then return end
    button.roomToSpareBar = true
    local render = button.render
    button.render = function(self)
        render(self)
        drawBar(self, playerNum)
    end
end

Events.OnRefreshInventoryWindowContainers.Add(function(page, state)
    if state ~= "end" then return end
    for _, button in ipairs(page.backpacks) do
        attach(button, page.player)
    end
end)
