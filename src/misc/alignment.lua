local alignment = {
    TOP_LEFT = 0,
    TOP = 1,
    TOP_RIGHT = 2,
    LEFT = 3,
    CENTER = 4,
    RIGHT = 5,
    BOTTOM_LEFT = 6,
    BOTTOM = 7,
    BOTTOM_RIGHT = 8
}

function alignment.align(o, align)
    o.x = o.x or 0
    o.y = o.y or 0
    o.width = o.width or 0
    o.height = o.height or 0
    align = align or alignment.TOP_LEFT

    if align == alignment.LEFT or align == alignment.CENTER or align == alignment.RIGHT then o.y = o.y - o.height / 2
    elseif align == alignment.BOTTOM_LEFT or align == alignment.BOTTOM or align == alignment.BOTTOM_RIGHT then o.y = o.y - o.height end

    if align == alignment.TOP or align == alignment.CENTER or align == alignment.BOTTOM then o.x = o.x - o.width / 2
    elseif align == alignment.TOP_RIGHT or align == alignment.RIGHT or align == alignment.BOTTOM_RIGHT then o.x = o.x - o.width end
end

return alignment