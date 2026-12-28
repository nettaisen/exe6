--!strict
-- Which of the Legacy Collection's own pictures is whose (@exelib/extract/redrawn).

local redrawn = require("@exelib/extract/redrawn")
local versions = require("./versions")

-- The chips whose picture is another's in other colors, but not pixel for pixel.
local LIKE = { pink_capsule = "white_capsule", purple_capsule = "white_capsule" }

local function gallery(_key: string, place: number): Art?
    return if place > 0 then art.gallery(redrawn.CHIPS.exe6, place) else nil
end

-- The sets the patch cards were sold in.
local CARDS = {
    { first = 1, small = 0x619D_28D6, large = 0x95ED_BAB8 },
    { first = 54, small = 0x5810_1413, large = 0xAC60_867D },
    { first = 107, small = 0x5E1D_3C75, large = 0xF4E3_00B8 },
}

-- The Crosses' faces, off the bars of the collection's own Cross window: each version's game has a sheet of its five
-- Crosses. (Each language's sheet has the same faces.) Two columns of bars: down the first the Crosses as chosen, then
-- off the cursor, of which it has room for four; down the second as used, then the last.
local ROW, COLUMN = 70, 330
-- A face is past its bar's frame, and as wide as to where any name starts.
local LEFT, SIZE = 4, { 136, 60 }
local CROSSES = 5

local function crosses(archive: string): FaceSheet
    local function at(column: number, row: number): { number }
        return { COLUMN * column + LEFT, ROW * row }
    end
    local faces: { { chosen: { number }, used: { number }, other: { number } } } = {}
    for k = 0, CROSSES - 1 do
        local other = if k < 4 then at(0, CROSSES + k) else at(1, CROSSES)
        table.insert(faces, { chosen = at(0, k), used = at(1, k), other = other })
    end
    return {
        archive = archive,
        file = archive .. "/data/ui/cross_en.pak",
        width = 640,
        size = SIZE,
        bar = { { 208, 128, 0 }, { 248, 184, 16 } },
        faces = faces,
    }
end

local pictures = {}

-- Give the chips their pictures redrawn.
function pictures.chips(chips: { ChipArt })
    redrawn.fill(chips, gallery, LIKE)
end

-- The collection's pictures of the rest.
function pictures.collection(): CollectionPictures
    return {
        patch_cards = redrawn.patch_cards(CARDS),
        illustrations = redrawn.ILLUSTRATIONS,
        form_faces = { [versions.FALZAR] = crosses("exe6f"), [versions.GREGAR] = crosses("exe6") },
    }
end

return pictures
