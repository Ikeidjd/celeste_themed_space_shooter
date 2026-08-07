local function makeSprite(filename)
    local out = love.graphics.newImage('res/sprites/' .. filename .. '.png')
    out:setFilter('nearest')
    return out
end

local sprites = {
    celeste = makeSprite('celeste'),
    storby = makeSprite('storby'),
    default = makeSprite('default'),
    bigBrother = makeSprite('bigBrother'),
    space = makeSprite('space'),
    gameover = makeSprite('gameover'),
    title = makeSprite('title')
}

return sprites