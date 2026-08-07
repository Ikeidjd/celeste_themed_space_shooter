local class = require "src.misc.class"
local sprites = require "src.res.sprites"

local scrollingBackground = {
    sprite = sprites.default,
    y = 0,
    speed = 300,
    type = 'scrollingBackground'
}

class:extend(scrollingBackground)

local function scroll(self)
    self.y = self.y + self.speed * love.timer.getDelta()
    if self.y >= 600 then self.y = self.y - 600 end
end

local function draw(self)
    if self.speed > 0 then love.graphics.draw(self.sprite, 0, self.y - 600, 0, 600 / self.sprite:getPixelWidth(), 600 / self.sprite:getPixelHeight()) end
    love.graphics.draw(self.sprite, 0, self.y, 0, 600 / self.sprite:getPixelWidth(), 600 / self.sprite:getPixelHeight())
end

function scrollingBackground:update()
    scroll(self)
    draw(self)
end

return scrollingBackground