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

-- Stand-ins for the game calls the client file makes.
local onRefresh
Events = { OnRefreshInventoryWindowContainers = {
    Add = function(fn) onRefresh = fn end } }
local function rgb(r, g, b)
    return { getR = function() return r end, getG = function() return g end,
        getB = function() return b end }
end
function getCore()
    return {
        getGoodHighlitedColor = function() return rgb(0, 1, 0) end,
        getBadHighlitedColor = function() return rgb(1, 0, 0) end,
    }
end
local mainInventory = {
    getCapacityWeight = function() return 10 end,
    getMaxWeight = function() return 20 end,
}
function getSpecificPlayer(_) -- the game takes a player number
    return { getInventory = function() return mainInventory end }
end
dofile("mod/RoomToSpare/42/media/lua/client/RoomToSpare/fill_bars.lua")

local rects, renders, weight = {}, 0, 10
local button = {
    width = 34, height = 34, capacity = 20,
    inventory = { getCapacityWeight = function() return weight end },
    render = function() renders = renders + 1 end,
    drawRect = function(_, x, y, w, h, a, r, g, b)
        rects[#rects + 1] = { w = w, r = r, g = g }
    end,
}
local page = { player = 0, backpacks = { button } }

onRefresh(page, "begin")
button:render()
check(#rects, 0, "no bar before the list is complete")
onRefresh(page, "end")
onRefresh(page, "end")
renders = 0
button:render()
check(renders, 1, "original render runs once")
check(#rects, 2, "one track and one fill after two refreshes")
check(rects[2].w, 15, "half of a 30 px bar")
check(rects[2].g, 1, "good color")

rects, weight = {}, 19
button:render()
check(rects[2].r, 1, "weight is read at draw time")

-- The game can leave another container's capacity on the main inventory.
rects, button.inventory, button.capacity = {}, mainInventory, 1
button:render()
check(rects[2].w, 15, "main inventory uses the character's max weight")
check(rects[2].g, 1, "half load is not red")

rects, button.capacity = {}, nil
button.inventory = { getCapacityWeight = function() return 1 end }
button:render()
check(#rects, 0, "no capacity, no bar")

-- Bars on carried bags in the item list.
package.preload["ISUI/ISInventoryItem"] = function() end
local icons = 0
ISInventoryItem = { renderItemIcon = function() icons = icons + 1 end }
function instanceof(item, class) return item.class == class end
dofile("mod/RoomToSpare/42/media/lua/client/RoomToSpare/bag_bars.lua")

local carried = true
local bag = {
    class = "InventoryContainer",
    getContainer = function()
        return { isInCharacterInventory = function() return carried end }
    end,
    getInventory = function()
        return {
            getCapacityWeight = function() return 6 end,
            getEffectiveCapacity = function() return 12 end,
        }
    end,
}
local pane = {
    Type = "ISInventoryPane", player = 0,
    drawRect = function(_, x, y, w) rects[#rects + 1] = { y = y, w = w } end,
}
local function icon(target, item, w, h)
    rects = {}
    ISInventoryItem.renderItemIcon(target, item, 10, 20, 1, w, h)
    return #rects
end

check(icon(pane, bag, 22, 22), 2, "carried bag gets a bar")
check(icons, 1, "the game still draws the icon")
check(rects[2].w, 11, "half of the icon width")
check(rects[2].y, 39, "bar sits at the bottom of the icon")
check(icon(pane, bag), 2, "icon view passes no size")
check(rects[2].w, 16, "defaults to 32 px")
carried = false
check(icon(pane, bag, 22, 22), 0, "a stored bag shows nothing")
carried = true
check(icon(pane, { class = "Food" }, 22, 22), 0, "only bags")
pane.Type = "ISContextMenu"
check(icon(pane, bag, 22, 22), 0, "only inventory lists")


-- A stack lists its first bag twice: once as the group header.
pane.Type, pane.column2, pane.itemHgt = "ISInventoryPane", 80, 24
local headerX = 80 - 22 - (24 - 22) / 2
local function iconAt(x)
    rects = {}
    ISInventoryItem.renderItemIcon(pane, bag, x, 20, 1, 22, 22)
    return #rects
end
pane.itemslist = { { items = { bag, bag, {} } } }
check(iconAt(headerX), 0, "no bar on the header of several bags")
check(iconAt(26), 2, "each bag under the header keeps its bar")
pane.itemslist = { { items = { bag, bag } } }
check(iconAt(headerX), 2, "a single bag keeps its bar")

print("ok")
