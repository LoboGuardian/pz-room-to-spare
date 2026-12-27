-- Draws a fill bar on the icon of each bag the character carries.
-- Bags stored elsewhere show nothing: the player has not checked them.
require "ISUI/ISInventoryItem"
local Fill = require "RoomToSpare/fill"
local Bar = require "RoomToSpare/bar"

local DEFAULT_SIZE = 32 -- the icon view passes no size

local function carriedRatio(item, player)
    if not instanceof(item, "InventoryContainer") then return nil end
    local holder = item:getContainer()
    if not holder or not holder:isInCharacterInventory(player) then
        return nil
    end
    local inside = item:getInventory()
    return Fill.ratio(
        inside:getCapacityWeight(), inside:getEffectiveCapacity(player))
end

-- The header of a group of bags draws the first one's icon, and one bar
-- cannot describe them all. A stack lists that first item twice.
local function isGroupHeader(pane, item, x, width)
    for _, stack in ipairs(pane.itemslist or {}) do
        if stack.items[1] == item then
            return #stack.items > 2
                and x == pane.column2 - width - (pane.itemHgt - width) / 2
        end
    end
    return false
end

local renderItemIcon = ISInventoryItem.renderItemIcon

function ISInventoryItem.renderItemIcon(self, item, x, y, alpha, w, h)
    renderItemIcon(self, item, x, y, alpha, w, h)
    -- Menus and crafting windows draw icons through this function too.
    if not item or self.Type ~= "ISInventoryPane" then return end
    if isGroupHeader(self, item, x, w or DEFAULT_SIZE) then return end
    local ratio = carriedRatio(item, getSpecificPlayer(self.player))
    if not ratio then return end
    Bar.draw(self, x, y + (h or DEFAULT_SIZE) - Bar.HEIGHT,
        w or DEFAULT_SIZE, ratio)
end
