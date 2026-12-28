--!strict
-- Which picture of the Legacy Collection's chip gallery is each chip's (@exelib/extract/redrawn).

local redrawn = require("@exelib/extract/redrawn")

-- The chips whose picture is another's in other colors, but not pixel for pixel.
local LIKE = { pink_capsule = "white_capsule", purple_capsule = "white_capsule" }

local function gallery(_key: string, place: number): Art?
    return if place > 0 then art.gallery(redrawn.CHIPS.exe6, place) else nil
end

return function(chips: { ChipArt })
    redrawn.fill(chips, gallery, LIKE)
end
