local collisions = {}

function collisions.collideRectPoint(rect, point)
    return rect.x <= point.x and rect.x + rect.width >= point.x and rect.y <= point.y and rect.y + rect.height >= point.y
end

local function collideRectOneWay(a, b)
    return collisions.collideRectPoint(a, {x = b.x, y = b.y})
    or collisions.collideRectPoint(a, {x = b.x + b.width, y = b.y})
    or collisions.collideRectPoint(a, {x = b.x + b.width, y = b.y + b.height})
    or collisions.collideRectPoint(a, {x = b.x, y = b.y + b.height})
end

function collisions.collideRect(a, b)
    return collideRectOneWay(a, b) or collideRectOneWay(b, a)
end

return collisions