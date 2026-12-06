local drawableSprite = require("structs.drawable_sprite")

local FemtoHelperLimitRefill = {}

FemtoHelperLimitRefill.name = "FemtoHelper/LimitRefill"
FemtoHelperLimitRefill.depth = -100
FemtoHelperLimitRefill.fieldInformation = {
    direction = {
        options = {
            "Up",
            "UpRight",
            "Right",
            "DownRight",
            "Down",
            "DownLeft",
            "Left",
            "UpLeft"
        },
        editable = false
    },
}
FemtoHelperLimitRefill.placements = {
}

-- i can't deal with this shit

for k, v in ipairs(FemtoHelperLimitRefill.fieldInformation.direction.options) do
    local placement = {
        name = "limit"..v,
        data = {
            oneUse = false,
            direction = v,
            respawnTime = 2.5,
            visualOffsetX = 0,
            visualOffsetY = 0,
            pulseFlag = "",
            strictDashCheck = true,
        }
    }
    table.insert(FemtoHelperLimitRefill.placements, placement)
end

function FemtoHelperLimitRefill.sprite(room, entity)
    local sprPath = "objects/FemtoHelper/limitRefill/"..(string.lower(entity.direction)).."/"

    local sprites = {}

    local vx = entity.visualOffsetX or 0;
    local vy = entity.visualOffsetY or 0;
    
    if vx ~= 0 or vy ~= 0 then
        local main = drawableSprite.fromTexture(sprPath.."outline", entity)
        table.insert(sprites, main)

        local offset_spr = drawableSprite.fromTexture(sprPath.."idle00", entity)
        offset_spr:setColor({1, 1, 1, 0.5})
        offset_spr:addPosition(vx, vy)
        table.insert(sprites, offset_spr)
    else
        local main = drawableSprite.fromTexture(sprPath.."idle00", entity)
        table.insert(sprites, main)
    end

    return sprites
end

-- i also can't deal with this shit

local cwtable = {
    Up = "UpRight",
    UpRight = "Right",
    Right = "DownRight",
    DownRight = "Down",
    Down = "DownLeft",
    DownLeft = "Left",
    Left = "UpLeft",
    UpLeft = "Up"
}

local ccwtable = {
    Up = "UpLeft",
    UpRight = "Up",
    Right = "UpRight",
    DownRight = "Right",
    Down = "DownRight",
    DownLeft = "Down",
    Left = "DownLeft",
    UpLeft = "Left"
}

local fliphtable = {
    Up = "Up",
    UpRight = "UpLeft",
    Right = "Left",
    DownRight = "DownLeft",
    Down = "Down",
    DownLeft = "DownRight",
    Left = "Right",
    UpLeft = "UpRight"
}

local flipvtable = {
    Up = "Down",
    UpRight = "DownRight",
    Right = "Right",
    DownRight = "UpRight",
    Down = "Up",
    DownLeft = "UpLeft",
    Left = "Left",
    UpLeft = "DownLeft"
}

function FemtoHelperLimitRefill.rotate(room, entity, direction)
    entity.direction = direction > 0 and cwtable[entity.direction] or ccwtable[entity.direction]
    return true
end

function FemtoHelperLimitRefill.flip(room, entity, horizontal, vertical)
    local way = horizontal and fliphtable or flipvtable

    if entity.direction == way[entity.direction] then return false end

    entity.direction = way[entity.direction]

    return true
end

return FemtoHelperLimitRefill