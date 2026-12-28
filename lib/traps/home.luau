--!strict
-- The way home for a navi whose trap (AntiDmg, AntiSwrd, BodyGrd) caught a
-- hit during the Beast Out rush (rules/beast/rush): the counter takes the
-- rush's place, and only the rush's end warps the navi home. The original
-- leaves the navi where the rush warped it, in the other side's area; here,
-- on purpose, the counter brings it home as it ends. Its home is its future
-- panel, reserved through the counter, so whatever else cuts in (a form
-- change, a flinch) settles it there too.

local home = {}

-- The counter took over from the rush: `x`, `y`, the panel the rush would
-- have warped back to, stays the navi's. (AntiDmg's and BodyGrd's vanish
-- reserves the panel it stands on instead.)
function home.keep(me: Object, x: number, y: number)
    if me.future_panel_x == x and me.future_panel_y == y then
        return
    end
    me:unreserve_panel(me.future_panel_x, me.future_panel_y)
    me.future_panel_x, me.future_panel_y = x, y
    me:reserve_panel(x, y)
end

-- The counter is ending: the navi is home, as at the rush's end. Nothing
-- for a navi that wasn't rushing (one sliding is on its way already).
function home.go(me: Object)
    if me.status.sliding or (me.future_panel_x == me.panel_x and me.future_panel_y == me.panel_y) then
        return
    end
    me:snap_to_future_panel()
    me.status.moving = false
    me.status.move_complete = true
end

return home
